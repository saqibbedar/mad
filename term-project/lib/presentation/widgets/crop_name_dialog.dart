import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../catalog.dart';

/// Asks for the name of a crop. Returns null when cancelled.
class CropNameDialog extends StatefulWidget {
  const CropNameDialog({super.key, required this.name});

  final String name;

  @override
  State<CropNameDialog> createState() => _CropNameDialogState();
}

class _CropNameDialogState extends State<CropNameDialog> {
  late final _name = TextEditingController(text: widget.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() => Navigator.pop(context, _name.text);

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('فصل کا نام · Crop name'),
    content: TextField(
      controller: _name,
      autofocus: true,
      inputFormatters: [LengthLimitingTextInputFormatter(maxCropNameLength)],
      decoration: const InputDecoration(hintText: 'مثلاً آلو، پیاز، چنا'),
      onSubmitted: (_) => _save(),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        style: FilledButton.styleFrom(minimumSize: const Size(88, 48)),
        onPressed: _save,
        child: const Text('Save'),
      ),
    ],
  );
}
