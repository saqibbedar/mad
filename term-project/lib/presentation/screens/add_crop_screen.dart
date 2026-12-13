import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class AddCropScreen extends ConsumerStatefulWidget {
  const AddCropScreen({super.key});

  @override
  ConsumerState<AddCropScreen> createState() => _AddCropScreenState();
}

class _AddCropScreenState extends ConsumerState<AddCropScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dateController = TextEditingController();
  CropCatalogOption? _selectedCrop;
  DateTime _sowingDate = DateTime.now().subtract(const Duration(days: 10));
  bool _showCropError = false;

  @override
  void initState() {
    super.initState();
    _dateController.text = _formatDate(_sowingDate);
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime d) => '${d.day} / ${d.month} / ${d.year}';

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _sowingDate,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      setState(() {
        _sowingDate = picked;
        _dateController.text = _formatDate(picked);
      });
    }
  }

  void _save() {
    final formValid = _formKey.currentState?.validate() ?? false;
    if (_selectedCrop == null) {
      setState(() => _showCropError = true);
      return;
    }
    if (!formValid) return;

    ref.read(cropsProvider.notifier).add(_selectedCrop!, _sowingDate);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved')),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('فصل منتخب کریں'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: ScreenBody(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(Gap.m),
            children: [
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: Gap.s,
                  crossAxisSpacing: Gap.s,
                  childAspectRatio: 0.95,
                ),
                itemCount: sampleCropCatalog.length,
                itemBuilder: (context, i) {
                  final option = sampleCropCatalog[i];
                  final isSelected = _selectedCrop?.id == option.id;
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
                        _selectedCrop = option;
                        _showCropError = false;
                      }),
                      child: Padding(
                        padding: const EdgeInsets.all(Gap.s),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              option.icon,
                              size: 32,
                              color: isSelected
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: Gap.s),
                            Text(
                              option.urduName,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              if (_showCropError) ...[
                const SizedBox(height: Gap.s),
                Text(
                  'Please select a crop',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
              const SizedBox(height: Gap.l),
              const SectionTitle(
                title: 'بوائی کی تاریخ',
                subtitle: 'approximate is fine — drives the stage calculation',
              ),
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: _pickDate,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                  labelText: 'Sowing date',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please pick a sowing date'
                    : null,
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
