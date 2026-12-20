import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/sync_status.dart';
import '../../domain/entities/user_profile.dart';
import '../catalog.dart';
import '../providers.dart';
import '../reminders_provider.dart';
import '../widgets/app_card.dart';
import '../widgets/async_body.dart';
import '../widgets/link_account_dialog.dart';
import '../widgets/screen_body.dart';
import '../widgets/write_feedback.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  // Says so plainly until the Firebase step: pretending would tell farmers
  // that their records are backed up when they are not.
  void _showNotConnected(BuildContext context) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      const SnackBar(
        content: Text('یہ سہولت ابھی دستیاب نہیں · Not connected yet'),
      ),
    );

  Future<void> _link(BuildContext context, {required bool isEmail}) async {
    final contact = await showDialog<String>(
      context: context,
      builder: (_) => LinkAccountDialog(isEmail: isEmail),
    );
    if (contact != null && context.mounted) _showNotConnected(context);
  }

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
    final statuses = [
      for (final c in ref.watch(cropsProvider).value ?? const [])
        c.crop.syncStatus,
      for (final p in ref.watch(problemsProvider).value ?? const [])
        p.syncStatus,
    ];
    final pending = statuses.where((s) => s == SyncStatus.pending).length;

    return ListView(
      padding: const EdgeInsets.all(Gap.m),
      children: [
        _AccountCard(isGuest: profile.isAnonymous),
        const SizedBox(height: Gap.s),
        AppCard(
          title: 'فون نمبر سے محفوظ کریں',
          subtitle: 'Phone OTP',
          icon: Icons.phone_android,
          onTap: () => _link(context, isEmail: false),
        ),
        AppCard(
          title: 'گوگل سے محفوظ کریں',
          subtitle: 'Google Sign-In',
          icon: Icons.account_circle_outlined,
          onTap: () => _link(context, isEmail: true),
        ),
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
            subtitle: Text(
              '$pending باقی · ${statuses.length - pending} محفوظ',
            ),
            trailing: FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(88, 48)),
              onPressed: pending == 0 ? null : () => _showNotConnected(context),
              child: const Text('ابھی سنک کریں'),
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
        const SizedBox(height: Gap.m),
        Text(
          'v1.0 · Weather data by Open-Meteo.com\nPlace data by GeoNames.org (CC BY 4.0)',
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
  const _AccountCard({required this.isGuest});

  final bool isGuest;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.m),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: theme.colorScheme.primaryContainer,
              child: const Icon(Icons.person_outline),
            ),
            const SizedBox(width: Gap.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isGuest ? 'مہمان اکاؤنٹ' : 'محفوظ اکاؤنٹ',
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
