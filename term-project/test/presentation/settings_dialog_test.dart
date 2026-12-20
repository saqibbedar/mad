import 'package:crop_and_weather_advisor/presentation/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final t in ['فون نمبر سے محفوظ کریں', 'گوگل سے محفوظ کریں']) {
    testWidgets('cancel $t', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: SettingsScreen())),
      );
      await tester.tap(find.text(t));
      await tester.pumpAndSettle();
      await tester.showKeyboard(find.byType(TextFormField));
      await tester.pump();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(AlertDialog), findsNothing);
    });
  }
}
