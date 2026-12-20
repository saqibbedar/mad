import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../catalog.dart';
import '../providers.dart';
import '../reminders_provider.dart';
import '../widgets/choice_tile.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/sowing_date_picker.dart';
import '../widgets/write_feedback.dart';

class AddCropScreen extends ConsumerStatefulWidget {
  const AddCropScreen({super.key});

  @override
  ConsumerState<AddCropScreen> createState() => _AddCropScreenState();
}

class _AddCropScreenState extends ConsumerState<AddCropScreen> {
  CropOption? _crop;
  DateTime _sowingDate = DateUtils.dateOnly(DateTime.now());
  bool _showCropError = false;
  bool _saving = false;
  final _name = TextEditingController();

  bool get _isOther => _crop?.id == 'other';

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await pickSowingDate(context, _sowingDate);
    if (picked != null && mounted) setState(() => _sowingDate = picked);
  }

  Future<void> _save() async {
    final crop = _crop;
    if (crop == null) {
      setState(() => _showCropError = true);
      return;
    }
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    final saved = await tryWrite(
      messenger,
      () => ref
          .read(cropsRepositoryProvider)
          .add(
            cropType: crop.id,
            cropName: _isOther ? _name.text : null,
            sowingDate: _sowingDate,
          ),
    );
    if (!mounted) return;
    if (!saved) {
      setState(() => _saving = false);
      return;
    }
    // The first crop is when reminders start to make sense, so ask now.
    if (ref.read(profileProvider).value?.notificationsEnabled ?? false) {
      unawaited(allowReminders(ref.read(reminderServiceProvider)));
    }
    messenger.showSnackBar(
      const SnackBar(content: Text('محفوظ ہو گیا · Saved')),
    );
    context.canPop() ? context.pop() : context.go('/crops');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('فصل منتخب کریں')),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: Gap.s,
              crossAxisSpacing: Gap.s,
              childAspectRatio: 0.95,
              children: [
                for (final option in cropOptions)
                  ChoiceTile(
                    label: option.urduName,
                    icon: option.icon,
                    selected: _crop?.id == option.id,
                    onTap: () => setState(() {
                      _crop = option;
                      _showCropError = false;
                    }),
                  ),
              ],
            ),
            if (_showCropError) ...[
              const SizedBox(height: Gap.s),
              Text(
                'فصل منتخب کریں · Please select a crop',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
            if (_isOther) ...[
              const SizedBox(height: Gap.m),
              TextField(
                controller: _name,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(maxCropNameLength),
                ],
                decoration: const InputDecoration(
                  labelText: 'فصل کا نام (اختیاری)',
                  hintText: 'مثلاً آلو، پیاز، چنا',
                ),
              ),
            ],
            const SizedBox(height: Gap.l),
            const SectionTitle(
              title: 'بوائی کی تاریخ',
              subtitle: 'اندازاً تاریخ بھی ٹھیک ہے',
            ),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today_outlined),
              label: Text(formatDate(_sowingDate)),
            ),
            const SizedBox(height: Gap.l),
            PrimaryButton(
              label: 'محفوظ کریں',
              icon: Icons.check,
              onPressed: _saving ? null : _save,
            ),
          ],
        ),
      ),
    );
  }
}
