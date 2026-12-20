import 'package:crop_and_weather_advisor/app/di.dart';
import 'package:crop_and_weather_advisor/domain/repositories/sync_repository.dart';
import 'package:crop_and_weather_advisor/domain/services/auth_service.dart';
import 'package:crop_and_weather_advisor/domain/usecases/sync_records.dart';
import 'package:crop_and_weather_advisor/presentation/screens/farm_location_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/settings_screen.dart';
import 'package:crop_and_weather_advisor/presentation/widgets/account_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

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

  group('google', () {
    testWidgets('secures the account', (tester) async {
      await openSettings(tester);
      await tapText(tester, _googleCard);
      await settle(tester);
      expect(find.text('Test Farmer'), findsOneWidget);
      expect(find.text('farmer@example.com'), findsOneWidget);
      expect(find.text(initialsOf('Test Farmer')), findsOneWidget);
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

  test('initials', () {
    expect(initialsOf(null), '');
    expect(initialsOf('  '), '');
    expect(initialsOf('farmer@example.com'), 'F');
    expect(initialsOf(' saqib  ali bedar '), 'S\u200cB');
    expect(initialsOf('علی خان'), 'ع\u200cخ');
  });

  testWidgets('a photo that does not load shows the initials', (tester) async {
    // Every download fails in widget tests.
    await tester.pumpWidget(
      const MaterialApp(
        home: AccountAvatar(
          account: Account(
            uid: 'a',
            isGuest: false,
            name: 'Test Farmer',
            photoUrl: 'https://example.com/photo.jpg',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsOneWidget);
    expect(find.text(initialsOf('Test Farmer')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('delete account', () {
    const button = 'اکاؤنٹ حذف کریں';

    /// A synced account with a crop and a photo.
    Future<void> openUsed(WidgetTester tester) async {
      await tester.runAsync(() async {
        await auth.linkGoogle();
        await crops.add(cropType: 'wheat', sowingDate: DateTime.now());
        await problems.add(
          category: 'spots',
          photoPath: await photos.save('/tmp/camera.jpg'),
        );
        await getIt<SyncRecords>()();
      });
      expect(cloud.documents, hasLength(3));
      await openSettings(tester);
      await tapText(tester, button);
    }

    /// Steps in small parts: the spinner never settles while the database works.
    Future<void> confirm(WidgetTester tester) async {
      await tester.tap(find.text('حذف کریں'));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
      }
      expect(find.byType(AlertDialog), findsNothing);
      await settle(tester);
    }

    Future<void> expectNothingLost(WidgetTester tester) async {
      expect(auth.deleted, isFalse);
      expect(photos.files, isNotEmpty);
      expect(await tester.runAsync(() => crops.watchAll().first), hasLength(1));
    }

    testWidgets('removes everything and starts again', (tester) async {
      await openUsed(tester);
      expect(reminders.scheduled, isNotEmpty);
      await confirm(tester);

      expect(find.byType(FarmLocationScreen), findsOneWidget);
      expect(cloud.documents, isEmpty);
      expect(auth.deleted, isTrue);
      expect(photos.files, isEmpty);
      expect(reminders.scheduled, isEmpty);
      await tester.runAsync(() async {
        expect(await crops.watchAll().first, isEmpty);
        expect(await problems.watchAll().first, isEmpty);
        expect((await profile.get()).hasLocation, isFalse);
      });
    });

    testWidgets('does nothing without a yes', (tester) async {
      await openUsed(tester);
      await tapText(tester, 'نہیں');
      await expectNothingLost(tester);
      expect(cloud.documents, hasLength(3));
    });

    testWidgets('needs the same Google account', (tester) async {
      await openUsed(tester);
      auth.ownerFailure = AuthFailureReason.wrongAccount;
      await confirm(tester);
      expect(find.textContaining('یہ وہ گوگل اکاؤنٹ نہیں'), findsOneWidget);
      await expectNothingLost(tester);
      expect(cloud.documents, hasLength(3));
    });

    testWidgets('stopping halfway keeps the phone and uploads again', (
      tester,
    ) async {
      await openUsed(tester);
      cloud.refused.add('users/guest'); // The crops are deleted before this.
      await confirm(tester);
      expect(find.textContaining('اکاؤنٹ حذف نہیں ہو سکا'), findsOneWidget);
      expect(find.byType(SettingsScreen), findsOneWidget);
      await expectNothingLost(tester);

      cloud.refused.clear();
      ScaffoldMessenger.of(tester.element(find.byType(SettingsScreen)))
          .clearSnackBars();
      await tester.pumpAndSettle();
      await tapText(tester, 'ابھی سنک کریں');
      await settle(tester);
      expect(cloud.documents, hasLength(3));
    });

    testWidgets('works for a guest who was never online', (tester) async {
      cloud.reachable = false;
      await openSettings(tester);
      await tapText(tester, button);
      await confirm(tester);
      expect(find.byType(FarmLocationScreen), findsOneWidget);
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
