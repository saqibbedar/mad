import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/crop.dart';
import '../../domain/entities/crop_progress.dart';
import '../catalog.dart';
import '../providers.dart';
import '../widgets/choice_tile.dart';
import '../widgets/primary_button.dart';
import '../widgets/problem_photo.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/write_feedback.dart';

class TagProblemScreen extends ConsumerStatefulWidget {
  const TagProblemScreen({super.key, this.photoPath});

  /// Temporary file from the camera, or null when there is no photo.
  final String? photoPath;

  @override
  ConsumerState<TagProblemScreen> createState() => _TagProblemScreenState();
}

class _TagProblemScreenState extends ConsumerState<TagProblemScreen> {
  final _note = TextEditingController();
  ProblemCategory? _category;
  Crop? _pickedCrop;
  bool _showCategoryError = false;
  bool _saving = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  // With a single crop there is nothing to ask.
  Crop? _cropFrom(List<CropProgress> crops) =>
      _pickedCrop ?? (crops.length == 1 ? crops.single.crop : null);

  Future<void> _save() async {
    final category = _category;
    if (category == null) {
      setState(() => _showCategoryError = true);
      return;
    }
    setState(() => _saving = true);
    final crop = _cropFrom(ref.read(cropsProvider).value ?? const []);
    final messenger = ScaffoldMessenger.of(context);
    final saved = await tryWrite(
      messenger,
      () => ref
          .read(logProblemProvider)
          .call(
            category: category.id,
            crop: crop,
            note: _note.text,
            photoPath: widget.photoPath,
          ),
    );
    if (!mounted) return;
    if (!saved) {
      setState(() => _saving = false);
      return;
    }
    messenger.showSnackBar(
      const SnackBar(content: Text('محفوظ ہو گیا · Saved')),
    );
    context.go('/problems');
  }

  Widget _categoryTile(ProblemCategory category) => ChoiceTile(
    label: category.urduTitle,
    icon: category.icon,
    iconColor: category.color,
    selected: _category?.id == category.id,
    onTap: () => setState(() {
      _category = category;
      _showCategoryError = false;
    }),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final crops = ref.watch(cropsProvider).value ?? const [];
    final selectedCrop = _cropFrom(crops);

    return Scaffold(
      appBar: AppBar(title: const Text('مسئلہ منتخب کریں')),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            ProblemPhoto(
              path: widget.photoPath,
              width: double.infinity,
              height: 200,
              placeholder: const ImagePlaceholder(
                icon: Icons.no_photography_outlined,
                label: 'تصویر نہیں ہے',
                height: 150,
              ),
            ),
            const SizedBox(height: Gap.m),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: Gap.s,
              crossAxisSpacing: Gap.s,
              childAspectRatio: 1.5,
              children: [
                for (final c in problemCategories.take(4)) _categoryTile(c),
              ],
            ),
            const SizedBox(height: Gap.s),
            SizedBox(height: 96, child: _categoryTile(problemCategories.last)),
            if (_showCategoryError) ...[
              const SizedBox(height: Gap.s),
              Text(
                'مسئلہ منتخب کریں · Please select a problem category',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
            if (crops.isNotEmpty) ...[
              const SizedBox(height: Gap.m),
              const SectionTitle(title: 'کون سی فصل؟'),
              Wrap(
                spacing: Gap.s,
                children: [
                  for (final p in crops)
                    ChoiceChip(
                      avatar: Icon(cropOption(p.crop.cropType).icon),
                      label: Text(cropOption(p.crop.cropType).urduName),
                      selected: selectedCrop?.id == p.crop.id,
                      onSelected: (_) => setState(() => _pickedCrop = p.crop),
                    ),
                ],
              ),
            ],
            const SizedBox(height: Gap.m),
            TextField(
              controller: _note,
              // Well under what the security rules accept.
              inputFormatters: [LengthLimitingTextInputFormatter(1000)],
              decoration: const InputDecoration(labelText: 'نوٹ (اختیاری)'),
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
