import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../domain/services/auth_service.dart';

class FirebaseAuthService implements AuthService {
  /// The project's web client id. It is public, like `firebase_options.dart`.
  static const _googleClientId =
      '609227355814-dafa61nbtgfrp15eqmr4rc50hdrisr57'
      '.apps.googleusercontent.com';
  static const _timeLimit = Duration(seconds: 30);

  final _auth = FirebaseAuth.instance;
  Future<void>? _googleReady;
  AuthCredential? _existing;

  @override
  Account? get current => switch (_auth.currentUser) {
    null => null,
    final user => _toAccount(user),
  };

  @override
  Future<Account> signIn() => _guard(() async => _toAccount(await _user()));

  @override
  Future<Account> linkGoogle() =>
      _guard(() async => _link(await _pickGoogleAccount()));

  @override
  Future<Account> openExisting() => _guard(() async {
    final result = await _auth
        .signInWithCredential(_existing!)
        .timeout(_timeLimit);
    _existing = null;
    return _toAccount(result.user!);
  });

  @override
  Future<void> confirmOwner() => _guard(() async {
    final user = _auth.currentUser;
    if (user == null || user.isAnonymous) return;
    await user
        .reauthenticateWithCredential(await _pickGoogleAccount())
        .timeout(_timeLimit);
  });

  @override
  Future<void> deleteAccount() => _guard(() async {
    final user = _auth.currentUser;
    if (user == null) return;
    try {
      await user.delete().timeout(_timeLimit);
    } on FirebaseAuthException catch (e) {
      // An old guest has no way to sign in again. Signing out loses the id,
      // and with it the last trace of the guest.
      if (!user.isAnonymous || e.code != 'requires-recent-login') rethrow;
      await _auth.signOut();
    }
  });

  Future<AuthCredential> _pickGoogleAccount() async {
    final google = GoogleSignIn.instance;
    await (_googleReady ??= google.initialize(serverClientId: _googleClientId));
    final account = await google.authenticate();
    return GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
  }

  Future<User> _user() async =>
      _auth.currentUser ??
      (await _auth.signInAnonymously().timeout(_timeLimit)).user!;

  Future<Account> _link(AuthCredential credential) async {
    final user = await _user();
    try {
      final result = await user
          .linkWithCredential(credential)
          .timeout(_timeLimit);
      return _toAccount(result.user!);
    } on FirebaseAuthException catch (e) {
      if (_reason(e) == AuthFailureReason.alreadyUsed) {
        _existing = e.credential ?? credential;
      }
      rethrow;
    }
  }

  Account _toAccount(User user) => Account(
    uid: user.uid,
    isGuest: user.isAnonymous,
    // Linking fills in the provider's details, not those of the user itself.
    contact: user.providerData.map((p) => p.email).nonNulls.firstOrNull,
    name: user.providerData.map((p) => p.displayName).nonNulls.firstOrNull,
    photoUrl: user.providerData.map((p) => p.photoURL).nonNulls.firstOrNull,
  );

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseAuthException catch (e) {
      debugPrint('Sign-in failed: ${e.code} ${e.message}');
      throw AuthFailure(_reason(e));
    } on GoogleSignInException catch (e) {
      debugPrint('Google sign-in failed: ${e.code} ${e.description}');
      throw AuthFailure(
        e.code == GoogleSignInExceptionCode.canceled
            ? AuthFailureReason.cancelled
            : AuthFailureReason.unavailable,
      );
    } on TimeoutException {
      throw const AuthFailure(AuthFailureReason.offline);
    }
  }

  AuthFailureReason _reason(FirebaseAuthException e) => switch (e.code) {
    'network-request-failed' => AuthFailureReason.offline,
    'too-many-requests' => AuthFailureReason.tooManyAttempts,
    'credential-already-in-use' ||
    'email-already-in-use' => AuthFailureReason.alreadyUsed,
    'user-mismatch' => AuthFailureReason.wrongAccount,
    _ => AuthFailureReason.unavailable,
  };
}
