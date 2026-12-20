// Checks for what the farmer types when securing the account. Each function
// returns an error message, or null when the value is fine.

/// A Pakistani mobile number: 11 digits, starting with 03.
final _pakistaniMobile = RegExp(r'^03[0-9]{9}$');

final _smsCode = RegExp(r'^[0-9]{6}$');

String? validatePakistaniMobile(String? value) =>
    _pakistaniMobile.hasMatch(value?.trim() ?? '')
    ? null
    : '11 ہندسوں کا نمبر لکھیں، جیسے 03001234567';

String? validateSmsCode(String? value) =>
    _smsCode.hasMatch(value?.trim() ?? '') ? null : '6 ہندسوں کا کوڈ لکھیں';

/// 03001234567 becomes +923001234567, the form Firebase needs.
String toInternational(String mobile) => '+92${mobile.trim().substring(1)}';
