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

  test('accepts normal email addresses', () {
    for (final ok in [
      'a@b.pk',
      'first.last+farm@mail.example.com',
      "o'neil@example.org",
      ' name@example.com ',
    ]) {
      expect(validateEmail(ok), isNull, reason: ok);
    }
  });

  test('refuses malformed email addresses', () {
    for (final bad in [
      null,
      '',
      'name',
      'name@',
      '@example.com',
      'name@example',
      'name@@example.com',
      'na me@example.com',
      'name@example..com',
      '.name@example.com',
      'name.@example.com',
      'a..b@example.com',
      'name@-example.com',
      'name@example.com.',
    ]) {
      expect(validateEmail(bad), isNotNull, reason: '$bad');
    }
  });
}
