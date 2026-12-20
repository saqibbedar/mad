// Checks for what the farmer types when securing the account. Each function
// returns an error message, or null when the value is fine.

/// A Pakistani mobile number: 11 digits, starting with 03.
final _pakistaniMobile = RegExp(r'^03[0-9]{9}$');

/// name@domain.tld, without spaces, double dots or dots and hyphens at the
/// edges of a part.
final _email = RegExp(
  r"^[A-Za-z0-9_%+'-]+(\.[A-Za-z0-9_%+'-]+)*"
  r'@([A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?\.)+[A-Za-z]{2,}$',
);

String? validatePakistaniMobile(String? value) =>
    _pakistaniMobile.hasMatch(value?.trim() ?? '')
    ? null
    : '11 ہندسوں کا نمبر لکھیں، جیسے 03001234567';

String? validateEmail(String? value) => _email.hasMatch(value?.trim() ?? '')
    ? null
    : 'درست ای میل لکھیں، جیسے name@example.com';
