import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';

class DistrictPickerScreen extends StatelessWidget {
  const DistrictPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('ضلع / تحصیل'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  labelText: 'تلاش کریں · Search districts',
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: sampleDistricts.length,
                itemBuilder: (context, i) {
                  final d = sampleDistricts[i];
                  final isSelected = d.id == 'charsadda';
                  return AppCard(
                    title: d.urduName,
                    subtitle: isSelected
                        ? '${d.englishName} — selected'
                        : d.englishName,
                    icon: Icons.location_city,
                    iconColor: isSelected ? theme.colorScheme.primary : null,
                    trailing: Icon(
                      isSelected
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: isSelected
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    onTap: () {},
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: PrimaryButton(
                label: 'تصدیق کریں',
                icon: Icons.check,
                onPressed: () => context.go('/'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
