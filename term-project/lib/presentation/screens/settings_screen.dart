import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/app_card.dart';
import '../widgets/screen_body.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _showLinkDialog(
    BuildContext context,
    WidgetRef ref, {
    required bool isEmail,
  }) async {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(isEmail ? 'گوگل اکاؤنٹ · Email' : 'فون نمبر · Phone OTP'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            keyboardType:
                isEmail ? TextInputType.emailAddress : TextInputType.phone,
            decoration: InputDecoration(
              labelText: isEmail ? 'Email' : 'Phone number',
              hintText: isEmail ? 'farmer@example.com' : '03001234567',
            ),
            validator: (v) {
              final text = v?.trim() ?? '';
              if (isEmail) {
                return text.contains('@') ? null : 'Please enter a valid email';
              }
              return text.length >= 10
                  ? null
                  : 'Enter at least 10 digits';
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(c, controller.text.trim());
              }
            },
            child: const Text('Link'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (result != null && context.mounted) {
      ref.read(settingsProvider.notifier).linkAccount(result);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Linked to $result')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final settings = ref.watch(settingsProvider);
    final location = ref.watch(locationProvider);
    final problems = ref.watch(problemsProvider);
    final pendingCount = problems.where((p) => !p.isSynced).length;
    final syncedCount = problems.where((p) => p.isSynced).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ترتیبات'),
      ),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Gap.m),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                settings.linkedContact == null
                                    ? 'مہمان اکاؤنٹ'
                                    : 'محفوظ اکاؤنٹ',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                settings.linkedContact ??
                                    'guest · uid kept on this phone only',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: Gap.s),
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: const Icon(Icons.person_outline),
                        ),
                      ],
                    ),
                    const Divider(height: Gap.l),
                    Text(
                      settings.linkedContact == null
                          ? 'فون بدلنے پر ریکارڈ واپس نہیں آئے گا'
                          : 'آپ کا ریکارڈ اکاؤنٹ کے ساتھ محفوظ ہے',
                      textAlign: TextAlign.right,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: Gap.s),
            AppCard(
              title: 'فون نمبر سے محفوظ کریں',
              subtitle: 'Phone OTP · linkWithCredential',
              icon: Icons.phone_android,
              onTap: () => _showLinkDialog(context, ref, isEmail: false),
            ),
            AppCard(
              title: 'گوگل سے محفوظ کریں',
              subtitle: 'Google Sign-In · same uid kept',
              icon: Icons.account_circle_outlined,
              onTap: () => _showLinkDialog(context, ref, isEmail: true),
            ),
            Card(
              margin: const EdgeInsets.only(bottom: Gap.s),
              child: ListTile(
                leading: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(88, 48),
                  ),
                  onPressed: () => context.push('/location'),
                  child: const Text('تبدیل کریں'),
                ),
                title: const Text(
                  'کھیت کا مقام',
                  textAlign: TextAlign.right,
                ),
                subtitle: Text(
                  location.selectedDistrict.urduName,
                  textAlign: TextAlign.right,
                ),
              ),
            ),
            Card(
              margin: const EdgeInsets.only(bottom: Gap.s),
              child: ListTile(
                leading: FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(96, 48),
                  ),
                  onPressed: pendingCount == 0
                      ? null
                      : () {
                          ref.read(problemsProvider.notifier).syncAllPending();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('All records synced')),
                          );
                        },
                  child: const Text('ابھی سنک کریں'),
                ),
                title: const Text(
                  'ڈیٹا کی سنکنگ',
                  textAlign: TextAlign.right,
                ),
                subtitle: Text(
                  '$pendingCount pending · $syncedCount synced',
                  textAlign: TextAlign.right,
                ),
              ),
            ),
            Card(
              margin: const EdgeInsets.only(bottom: Gap.s),
              child: SwitchListTile(
                value: settings.notificationsEnabled,
                onChanged: (v) =>
                    ref.read(settingsProvider.notifier).toggleNotifications(v),
                title: const Text(
                  'یاد دہانیاں',
                  textAlign: TextAlign.right,
                ),
                subtitle: const Text(
                  'milestone notifications',
                  textAlign: TextAlign.right,
                ),
              ),
            ),
            Card(
              child: SwitchListTile(
                value: settings.darkModeEnabled,
                onChanged: (v) =>
                    ref.read(settingsProvider.notifier).toggleDarkMode(v),
                title: const Text(
                  'ڈارک تھیم',
                  textAlign: TextAlign.right,
                ),
                subtitle: const Text(
                  'dark mode',
                  textAlign: TextAlign.right,
                ),
              ),
            ),
            const SizedBox(height: Gap.m),
            Text(
              'uid a7f3…c21 · v1.0 · nothing is deleted when an account is linked',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
