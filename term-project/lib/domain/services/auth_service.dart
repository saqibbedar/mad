/// The signed-in farmer. A guest is an account too, but is lost with the phone.
class Account {
  const Account({required this.uid, required this.isGuest, this.contact});

  final String uid;
  final bool isGuest;

  /// The email or phone number it is secured with.
  final String? contact;
}

enum AuthFailureReason {
  cancelled,
  offline,
  wrongCode,
  codeExpired,
  tooManyAttempts,

  /// The Google account or number already belongs to another farmer account.
  /// [AuthService.openExisting] switches to that one.
  alreadyUsed,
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

  /// Sends a code by SMS to a number like `+923001234567`. Returns the secured
  /// account when the phone confirmed the number without a code, else null.
  Future<Account?> sendCode(String phone);

  /// Secures the current account with the number [sendCode] was sent to.
  Future<Account> confirmCode(String code);

  /// Opens the account that caused [AuthFailureReason.alreadyUsed].
  Future<Account> openExisting();
}
