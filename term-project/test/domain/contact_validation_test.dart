import 'package:crop_and_weather_advisor/domain/validation/contact_validation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts Pakistani mobile numbers', () {
    for (final ok in ['03001234567', '03451234567', ' 03701234567 ']) {
      expect(validatePakistaniMobile(ok), isNull, reason: ok);
    }
  });

  test('refuses everything else', () {
    for (final bad in [
      null,
      '',
      '0300123456', // 10 digits
      '030012345678', // 12 digits
      '04231234567', // landline
      '3001234567',
      '+923001234567',
      '0300-1234567',
      '0300123456a',
      '۰۳۰۰۱۲۳۴۵۶۷',
    ]) {
      expect(validatePakistaniMobile(bad), isNotNull, reason: '$bad');
    }
  });

  test('an SMS code has six digits', () {
    expect(validateSmsCode('123456'), isNull);
    for (final bad in [null, '', '12345', '1234567', '12345a']) {
      expect(validateSmsCode(bad), isNotNull, reason: '$bad');
    }
  });

  test('numbers are sent in international form', () {
    expect(toInternational(' 03001234567 '), '+923001234567');
  });
}
