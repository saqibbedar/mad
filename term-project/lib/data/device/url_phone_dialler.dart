import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../domain/services/phone_dialler.dart';

class UrlPhoneDialler implements PhoneDialler {
  @override
  Future<bool> open(String number) async {
    try {
      return await launchUrl(Uri(scheme: 'tel', path: number));
    } on PlatformException {
      return false;
    }
  }
}
