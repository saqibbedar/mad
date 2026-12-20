/// The signed-in farmer. A guest is an account too, but is lost with the phone.
class Account {
  const Account({
    required this.uid,
    required this.isGuest,
    this.contact,
    this.name,
    this.photoUrl,
  });

  final String uid;
  final bool isGuest;

  /// The email address it is secured with.
  final String? contact;
  final String? name;
  final String? photoUrl;
}

enum AuthFailureReason {
  cancelled,
  offline,
  tooManyAttempts,

  /// The Google account already belongs to another farmer account.
  /// [AuthService.openExisting] switches to that one.
  alreadyUsed,

  /// [AuthService.confirmOwner] was answered with another Google account.
  wrongAccount,
  unavailable,
}

class AuthFailure implements Exception {
  const AuthFailure(this.reason);

  final AuthFailureReason reason;
}

/// Every method throws an [AuthFailure] when it does not succeed.
abstract class AuthService {
  Account? get current;

  /// Returns the current account, or makes a guest when there is none.
  Future<Account> signIn();

  /// Secures the current account with Google. The id stays the same, so no
  /// record has to move.
  Future<Account> linkGoogle();

  /// Opens the account that caused [AuthFailureReason.alreadyUsed].
  Future<Account> openExisting();

  /// Asks for the Google account again, which Firebase needs before a delete.
  /// Does nothing for a guest.
  Future<void> confirmOwner();

  /// Deletes the current account. The next [signIn] makes a new guest.
  Future<void> deleteAccount();
}
