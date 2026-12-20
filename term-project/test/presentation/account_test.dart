import 'package:crop_and_weather_advisor/app/di.dart';
import 'package:crop_and_weather_advisor/domain/repositories/sync_repository.dart';
import 'package:crop_and_weather_advisor/domain/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

const _phoneCard = 'فون نمبر سے محفوظ کریں';
const _googleCard = 'گوگل سے محفوظ کریں';

void main() {
  setUp(() async {
    await setUpApp();
    await saveFarm();
  });

  Future<void> openSettings(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
  }

  /// The database answers in real time, the screen in test time.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pumpAndSettle();
    }
  }

  group('phone', () {
    final field = find.byType(TextFormField);

    testWidgets('Cancel closes the dialog cleanly', (tester) async {
      await openSettings(tester);
      await tapText(tester, _phoneCard);
      await tester.showKeyboard(field);
      await tapText(tester, 'Cancel');
      expect(tester.takeException(), isNull);
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('a wrong number is never sent', (tester) async {
      await openSettings(tester);
      await tapText(tester, _phoneCard);
      for (final wrong in ['', '0300123456', '04001234567']) {
        await tester.enterText(field, wrong);
        await tapText(tester, 'Send code');
        expect(find.textContaining('11 ہندسوں'), findsOneWidget);
      }
      expect(auth.codesSentTo, isEmpty);

      // Letters, dashes and a twelfth digit cannot be typed at all.
      await tester.enterText(field, '');
      await tester.enterText(field, '0300-1234567x89');
      expect(find.text('03001234567'), findsOneWidget);
    });

    testWidgets('the right code secures the account', (tester) async {
      await openSettings(tester);
      await tapText(tester, _phoneCard);
      await tester.enterText(field, '03001234567');
      await tapText(tester, 'Send code');
      expect(auth.codesSentTo, ['+923001234567']);

      await tester.enterText(field, '12345');
      await tapText(tester, 'Confirm');
      expect(find.textContaining('6 ہندسوں'), findsOneWidget);
      await tester.enterText(field, '000000');
      await tapText(tester, 'Confirm');
      expect(find.textContaining('کوڈ درست نہیں'), findsOneWidget);

      await tester.enterText(field, '123456');
      await tapText(tester, 'Confirm');
      await settle(tester);
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('محفوظ اکاؤنٹ'), findsOneWidget);
      expect(find.text('+923001234567'), findsOneWidget);
      expect(find.text(_phoneCard), findsNothing);
      expect(cloud.documents.keys, contains('users/guest'));
    });
  });

  group('google', () {
    testWidgets('secures the account', (tester) async {
      await openSettings(tester);
      await tapText(tester, _googleCard);
      await settle(tester);
      expect(find.text('محفوظ اکاؤنٹ'), findsOneWidget);
      expect(find.text('farmer@example.com'), findsOneWidget);
    });

    testWidgets('closing the account picker says nothing', (tester) async {
      auth.failure = AuthFailureReason.cancelled;
      await openSettings(tester);
      await tapText(tester, _googleCard);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.text(_googleCard), findsOneWidget); // Still a guest.
    });

    testWidgets('no internet is explained', (tester) async {
      auth.failure = AuthFailureReason.offline;
      await openSettings(tester);
      await tapText(tester, _googleCard);
      expect(find.textContaining('انٹرنیٹ دستیاب نہیں'), findsOneWidget);
      expect(find.text(_googleCard), findsOneWidget); // Still a guest.
    });

    testWidgets('an existing account is opened only after asking', (
      tester,
    ) async {
      auth.failure = AuthFailureReason.alreadyUsed;
      cloud.documents['users/existing/crops/old'] = {
        'cropType': 'rice',
        'sowingDate': DateTime.now(),
        'updatedAt': DateTime.now(),
        'deletedAt': null,
      };
      await openSettings(tester);
      await tapText(tester, _googleCard);
      await tapText(tester, 'نہیں');
      expect(auth.account?.uid, isNot('existing'));

      await tapText(tester, _googleCard);
      await tapText(tester, 'ریکارڈ لائیں');
      await settle(tester);
      final restored = await tester.runAsync(() => crops.watchAll().first);
      expect(restored!.single.id, 'old');
    });
  });

  group('sync', () {
    Future<SyncCounts> counts(WidgetTester tester) async => (await tester
        .runAsync(() => getIt<SyncRepository>().watchCounts().first))!;

    testWidgets('waits for internet, then runs by itself', (tester) async {
      await pumpApp(tester);
      await tester.pump(const Duration(seconds: 5));
      expect(cloud.documents, isEmpty);

      network.connect();
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await settle(tester);
      expect(cloud.documents.keys, ['users/guest']);

      // A later change follows without asking.
      await tester.runAsync(
        () => crops.add(cropType: 'wheat', sowingDate: DateTime.now()),
      );
      await settle(tester);
      await tester.pump(const Duration(seconds: 2));
      await settle(tester);
      expect(cloud.documents, hasLength(2));
      expect((await counts(tester)).pending, 0);
      await tester.pump(const Duration(seconds: 3)); // Nothing left to start.
    });

    testWidgets('the button reports success and failure', (tester) async {
      await openSettings(tester);
      cloud.reachable = false;
      await tapText(tester, 'ابھی سنک کریں');
      await settle(tester);
      expect(find.textContaining('سنک نہیں ہو سکا'), findsOneWidget);
      expect((await counts(tester)).pending, 1);

      cloud.reachable = true;
      await tapText(tester, 'ابھی سنک کریں');
      await settle(tester);
      expect(find.text('سب ریکارڈ محفوظ ہو گیا'), findsOneWidget);
      expect((await counts(tester)).pending, 0);
    });
  });
}
