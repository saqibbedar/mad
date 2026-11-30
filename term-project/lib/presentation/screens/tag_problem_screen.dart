import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../widgets/primary_button.dart';
import '../widgets/shared_components.dart';

class TagProblemScreen extends StatelessWidget {
  const TagProblemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('مسئلہ منتخب کریں'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const ImagePlaceholder(
              icon: Icons.photo_camera_back_outlined,
              label: 'photo just taken',
              height: 150,
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.5,
              ),
              itemCount: 4,
              itemBuilder: (context, i) {
                final cat = sampleProblemCategories[i];
                final isSelected = i == 0;
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: isSelected
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outlineVariant,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(cat.icon, size: 32, color: cat.color),
                        const SizedBox(height: 8),
                        Text(
                          cat.urduTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {},
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Icon(
                        sampleProblemCategories[4].icon,
                        size: 28,
                        color: sampleProblemCategories[4].color,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        sampleProblemCategories[4].urduTitle,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                IconButton.outlined(
                  onPressed: () {},
                  icon: const Icon(Icons.mic_none),
                  tooltip: 'Voice note',
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'نوٹ (اختیاری)',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'محفوظ کریں',
              icon: Icons.check,
              onPressed: () => context.go('/problems'),
            ),
          ],
        ),
      ),
    );
  }
}
