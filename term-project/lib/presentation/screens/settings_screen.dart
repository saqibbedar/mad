import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/version.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/services/auth_service.dart';
import '../catalog.dart';
import '../cloud_sync_provider.dart';
import '../providers.dart';
import '../reminders_provider.dart';
import '../widgets/account_avatar.dart';
import '../widgets/app_card.dart';
import '../widgets/async_body.dart';
import '../widgets/ltr_text.dart';
import '../widgets/screen_body.dart';
import '../widgets/write_feedback.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _linkGoogle(BuildContext context, WidgetRef ref) async {
    AuthFailureReason? failure;
    try {
      await ref.read(authServiceProvider).linkGoogle();
    } on AuthFailure catch (e) {
      failure = e.reason;
    }
    if (context.mounted) await _finishLink(context, ref, failure);
  }

  Future<void> _finishLink(
    BuildContext context,
    WidgetRef ref,
    AuthFailureReason? failure,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final sync = ref.read(cloudSyncProvider.notifier);
    if (failure == AuthFailureReason.cancelled) return;
    if (failure == AuthFailureReason.alreadyUsed) {
      if (!await _askToOpenExisting(context)) return;
      try {
        await ref.read(authServiceProvider).openExisting();
        failure = null;
      } on AuthFailure catch (e) {
        failure = e.reason;
      }
    }
    if (failure != null) return _say(messenger, failure.urdu);
    // A copy that was already running may still be using the guest account.
    await sync.finishRunning();
    final copied = await sync.syncNow();
    _say(
      messenger,
      copied
          ? 'اکاؤنٹ محفوظ ہو گیا'
          : 'اکاؤنٹ محفوظ ہو گیا، ریکارڈ انٹرنیٹ ملنے پر سنک ہوگا',
    );
  }

  Future<bool> _askToOpenExisting(BuildContext context) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('یہ اکاؤنٹ پہلے سے موجود ہے'),
          content: const Text(
            'کیا اس کا محفوظ ریکارڈ اس فون پر لانا ہے؟ '
            'اس فون کا ریکارڈ بھی اسی اکاؤنٹ میں شامل ہو جائے گا۔',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('نہیں'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(88, 48)),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('ریکارڈ لائیں'),
            ),
          ],
        ),
      ) ??
      false;

  Future<void> _syncNow(WidgetRef ref, ScaffoldMessengerState messenger) async {
    final copied = await ref.read(cloudSyncProvider.notifier).syncNow();
    _say(
      messenger,
      copied ? 'سب ریکارڈ محفوظ ہو گیا' : 'سنک نہیں ہو سکا، انٹرنیٹ چیک کریں',
    );
  }

  Future<void> _deleteAccount(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final auth = ref.read(authServiceProvider);
    final sync = ref.read(cloudSyncProvider.notifier);
    final delete = ref.read(deleteAccountProvider);
    if (!await _askToDeleteAccount(context)) return;

    String? failure;
    try {
      await auth.confirmOwner();
      if (!context.mounted) return;
      _showDeleting(context);
      try {
        await sync.pauseDuring(delete.call);
      } finally {
        if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
      }
    } on AuthFailure catch (e) {
      if (e.reason == AuthFailureReason.cancelled) return;
      failure = e.reason.urdu;
    } catch (e) {
      debugPrint('Could not delete the account: $e');
      failure = 'اکاؤنٹ حذف نہیں ہو سکا، انٹرنیٹ چیک کر کے دوبارہ کوشش کریں';
    }
    if (failure != null) return _say(messenger, failure);
    _say(messenger, 'اکاؤنٹ اور سارا ریکارڈ حذف ہو گیا');
    router.go('/splash');
  }

  Future<bool> _askToDeleteAccount(BuildContext context) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) {
          final colors = Theme.of(context).colorScheme;
          return AlertDialog(
            icon: Icon(Icons.warning_amber, color: colors.error),
            title: const Text('اکاؤنٹ حذف کریں؟'),
            content: const Text(
              'آپ کی فصلیں، مسائل، تصاویر اور ترتیبات ہمیشہ کے لیے حذف ہو '
              'جائیں گی۔ یہ واپس نہیں آ سکتیں۔',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('نہیں'),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(88, 48),
                  backgroundColor: colors.error,
                  foregroundColor: colors.onError,
                ),
                onPressed: () => Navigator.pop(context, true),
                child: const Text('حذف کریں'),
              ),
            ],
          );
        },
      ) ??
      false;

  void _showDeleting(BuildContext context) => showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const PopScope(
      canPop: false, // Stopping halfway would leave half of the records.
      child: AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: Gap.m),
            Expanded(child: Text('حذف ہو رہا ہے…')),
          ],
        ),
      ),
    ),
  );

  void _say(ScaffoldMessengerState messenger, String message) => messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _setReminders(
    WidgetRef ref,
    ScaffoldMessengerState messenger, {
    required bool on,
  }) async {
    final repository = ref.read(profileRepositoryProvider);
    if (on && !await allowReminders(ref.read(reminderServiceProvider))) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('فون کی ترتیبات میں نوٹیفکیشن کی اجازت دیں'),
        ),
      );
      return;
    }
    await tryWrite(messenger, () => repository.setNotificationsEnabled(on));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('ترتیبات')),
      body: ScreenBody(
        child: AsyncBody(
          value: ref.watch(profileProvider),
          onRetry: () => ref.invalidate(profileProvider),
          data: (profile) => _content(context, ref, profile),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, WidgetRef ref, UserProfile profile) {
    final theme = Theme.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(profileRepositoryProvider);
    final counts =
        ref.watch(syncCountsProvider).value ?? (pending: 0, synced: 0);
    final syncing = ref.watch(cloudSyncProvider);

    return ListView(
      padding: const EdgeInsets.all(Gap.m),
      children: [
        _AccountCard(
          isGuest: profile.isAnonymous,
          account: ref.read(authServiceProvider).current,
        ),
        const SizedBox(height: Gap.s),
        if (profile.isAnonymous) ...[
          AppCard(
            title: 'گوگل سے محفوظ کریں',
            subtitle: 'Google Sign-In',
            icon: Icons.account_circle_outlined,
            onTap: () => _linkGoogle(context, ref),
          ),
        ],
        Card(
          margin: const EdgeInsets.only(bottom: Gap.s),
          child: ListTile(
            title: const Text('کھیت کا مقام'),
            subtitle: Text(profile.placeName),
            trailing: OutlinedButton(
              style: OutlinedButton.styleFrom(minimumSize: const Size(88, 48)),
              onPressed: () => context.push('/location'),
              child: const Text('تبدیل کریں'),
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.only(bottom: Gap.s),
          child: ListTile(
            title: const Text('ڈیٹا کی سنکنگ'),
            subtitle: Text('${counts.pending} باقی · ${counts.synced} محفوظ'),
            trailing: FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(88, 48)),
              onPressed: syncing ? null : () => _syncNow(ref, messenger),
              child: Text(syncing ? 'سنک ہو رہا ہے…' : 'ابھی سنک کریں'),
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.only(bottom: Gap.s),
          child: SwitchListTile(
            value: profile.notificationsEnabled,
            onChanged: (v) => _setReminders(ref, messenger, on: v),
            title: const Text('یاد دہانیاں'),
          ),
        ),
        Card(
          child: SwitchListTile(
            value: profile.darkModeEnabled,
            onChanged: (v) =>
                tryWrite(messenger, () => repository.setDarkModeEnabled(v)),
            title: const Text('ڈارک تھیم'),
          ),
        ),
        const SizedBox(height: Gap.l),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: theme.colorScheme.error,
            side: BorderSide(color: theme.colorScheme.error),
          ),
          onPressed: () => _deleteAccount(context, ref),
          icon: const Icon(Icons.delete_forever_outlined),
          label: const Text('اکاؤنٹ حذف کریں'),
        ),
        const SizedBox(height: Gap.m),
        Text(
          'v$appVersion · Weather data by Open-Meteo.com\nPlace data by GeoNames.org (CC BY 4.0)',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard({required this.isGuest, this.account});

  final bool isGuest;
  final Account? account;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.m),
        child: Row(
          children: [
            AccountAvatar(account: account),
            const SizedBox(width: Gap.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isGuest ? 'مہمان اکاؤنٹ' : account?.name ?? 'محفوظ اکاؤنٹ',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isGuest
                        ? 'فون بدلنے پر ریکارڈ واپس نہیں آئے گا'
                        : 'آپ کا ریکارڈ اکاؤنٹ کے ساتھ محفوظ ہے',
                    style: theme.textTheme.bodyMedium,
                  ),
                  if (account?.contact case final email?) LtrText(email),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
