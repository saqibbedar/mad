import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class TagProblemScreen extends ConsumerStatefulWidget {
  const TagProblemScreen({super.key});

  @override
  ConsumerState<TagProblemScreen> createState() => _TagProblemScreenState();
}

class _TagProblemScreenState extends ConsumerState<TagProblemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();
  ProblemCategoryOption? _selectedCategory;
  bool _showCategoryError = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    final formValid = _formKey.currentState?.validate() ?? false;
    if (_selectedCategory == null) {
      setState(() => _showCategoryError = true);
      return;
    }
    if (!formValid) return;

    final crops = ref.read(cropsProvider);
    final cropUrdu = crops.isNotEmpty ? crops.first.urduName : 'گندم';

    ref.read(problemsProvider.notifier).add(
          category: _selectedCategory!,
          cropUrdu: cropUrdu,
          note: _noteController.text,
        );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved')),
    );
    context.go('/problems');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final otherCat = sampleProblemCategories[4];
    final otherSelected = _selectedCategory?.id == otherCat.id;

    return Scaffold(
      appBar: AppBar(
        title: const Text('مسئلہ منتخب کریں'),
      ),
      body: ScreenBody(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(Gap.m),
            children: [
              const ImagePlaceholder(
                icon: Icons.photo_camera_back_outlined,
                label: 'photo just taken',
                height: 150,
              ),
              const SizedBox(height: Gap.m),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: Gap.s,
                  crossAxisSpacing: Gap.s,
                  childAspectRatio: 1.5,
                ),
                itemCount: 4,
                itemBuilder: (context, i) {
                  final cat = sampleProblemCategories[i];
                  final isSelected = _selectedCategory?.id == cat.id;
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
                      onTap: () => setState(() {
                        _selectedCategory = cat;
                        _showCategoryError = false;
                      }),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(cat.icon, size: 32, color: cat.color),
                          const SizedBox(height: Gap.s),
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
              const SizedBox(height: Gap.s),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: otherSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outlineVariant,
                    width: otherSelected ? 2 : 1,
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => setState(() {
                    _selectedCategory = otherCat;
                    _showCategoryError = false;
                  }),
                  child: Padding(
                    padding: const EdgeInsets.all(Gap.m),
                    child: Column(
                      children: [
                        Icon(
                          otherCat.icon,
                          size: 28,
                          color: otherCat.color,
                        ),
                        const SizedBox(height: Gap.s),
                        Text(
                          otherCat.urduTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_showCategoryError) ...[
                const SizedBox(height: Gap.s),
                Text(
                  'Please select a problem category',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
              const SizedBox(height: Gap.m),
              Row(
                children: [
                  IconButton.outlined(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Voice note mic ready on device'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.mic_none),
                    tooltip: 'Voice note',
                  ),
                  const SizedBox(width: Gap.s),
                  Expanded(
                    child: TextFormField(
                      controller: _noteController,
                      decoration: const InputDecoration(
                        labelText: 'نوٹ (اختیاری)',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Gap.l),
              PrimaryButton(
                label: 'محفوظ کریں',
                icon: Icons.check,
                onPressed: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
