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
  String? _verificationId;
  AuthCredential? _existing;

  @override
  Account? get current => switch (_auth.currentUser) {
    null => null,
    final user => _toAccount(user),
  };

  @override
  Future<Account> signIn() => _guard(() async => _toAccount(await _user()));

  @override
  Future<Account> linkGoogle() => _guard(() async {
    final google = GoogleSignIn.instance;
    await (_googleReady ??= google.initialize(serverClientId: _googleClientId));
    final account = await google.authenticate();
    return _link(
      GoogleAuthProvider.credential(idToken: account.authentication.idToken),
    );
  });

  @override
  Future<Account?> sendCode(String phone) => _guard(() async {
    // A credential means the phone confirmed the number by itself.
    final result = Completer<AuthCredential?>();
    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: Duration.zero, // The farmer types the code.
      verificationCompleted: (credential) {
        if (!result.isCompleted) result.complete(credential);
      },
      verificationFailed: (e) {
        if (!result.isCompleted) result.completeError(e);
      },
      codeSent: (id, _) {
        _verificationId = id;
        if (!result.isCompleted) result.complete(null);
      },
      codeAutoRetrievalTimeout: (_) {},
    );
    // Longer than the rest: Google may show a check in the browser first.
    final credential = await result.future.timeout(const Duration(minutes: 2));
    return credential == null ? null : _link(credential);
  });

  @override
  Future<Account> confirmCode(String code) => _guard(
    () => _link(
      PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: code,
      ),
    ),
  );

  @override
  Future<Account> openExisting() => _guard(() async {
    final result = await _auth
        .signInWithCredential(_existing!)
        .timeout(_timeLimit);
    _existing = null;
    return _toAccount(result.user!);
  });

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
        // An SMS code works once, so Firebase hands back a new credential.
        _existing = e.credential ?? credential;
      }
      rethrow;
    }
  }

  Account _toAccount(User user) => Account(
    uid: user.uid,
    isGuest: user.isAnonymous,
    contact: user.providerData
        .map((p) => p.email ?? p.phoneNumber)
        .nonNulls
        .firstOrNull,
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
    'invalid-verification-code' => AuthFailureReason.wrongCode,
    'session-expired' => AuthFailureReason.codeExpired,
    'too-many-requests' => AuthFailureReason.tooManyAttempts,
    'credential-already-in-use' ||
    'email-already-in-use' => AuthFailureReason.alreadyUsed,
    // Includes real SMS on the free plan (billing-not-enabled).
    _ => AuthFailureReason.unavailable,
  };
}
