import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/app_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('ترتیبات'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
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
                                'مہمان اکاؤنٹ',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'guest · uid kept on this phone only',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: const Icon(Icons.person_outline),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      'فون بدلنے پر ریکارڈ واپس نہیں آئے گا',
                      textAlign: TextAlign.right,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            AppCard(
              title: 'فون نمبر سے محفوظ کریں',
              subtitle: 'Phone OTP · linkWithCredential',
              icon: Icons.phone_android,
              onTap: () {},
            ),
            AppCard(
              title: 'گوگل سے محفوظ کریں',
              subtitle: 'Google Sign-In · same uid kept',
              icon: Icons.account_circle_outlined,
              onTap: () {},
            ),
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(88, 40),
                  ),
                  onPressed: () => context.push('/location'),
                  child: const Text('تبدیل کریں'),
                ),
                title: const Text(
                  'کھیت کا مقام',
                  textAlign: TextAlign.right,
                ),
                subtitle: const Text(
                  'چارسدہ',
                  textAlign: TextAlign.right,
                ),
              ),
            ),
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(96, 40),
                  ),
                  onPressed: () {},
                  child: const Text('ابھی سنک کریں'),
                ),
                title: const Text(
                  'ڈیٹا کی سنکنگ',
                  textAlign: TextAlign.right,
                ),
                subtitle: const Text(
                  '1 pending · 2 synced',
                  textAlign: TextAlign.right,
                ),
              ),
            ),
            Card(
              child: SwitchListTile(
                value: true,
                onChanged: (_) {},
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
            const SizedBox(height: 16),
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
