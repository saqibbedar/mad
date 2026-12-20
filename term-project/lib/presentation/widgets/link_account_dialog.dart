import 'package:flutter/material.dart';

/// Asks for an email or a phone number and returns it, or null on Cancel.
///
/// The dialog owns its controller. The caller must not dispose one after
/// `showDialog` returns: the closing animation still uses it.
class LinkAccountDialog extends StatefulWidget {
  const LinkAccountDialog({super.key, required this.isEmail});

  final bool isEmail;

  @override
  State<LinkAccountDialog> createState() => _LinkAccountDialogState();
}

class _LinkAccountDialogState extends State<LinkAccountDialog> {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _phone = RegExp(r'^\+?\d{10,14}$');

  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _validate(String? value) {
    final text = value?.trim() ?? '';
    if (widget.isEmail) {
      return _email.hasMatch(text) ? null : 'Please enter a valid email';
    }
    return _phone.hasMatch(text) ? null : 'Enter at least 10 digits';
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, _controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEmail = widget.isEmail;
    return AlertDialog(
      title: Text(isEmail ? 'گوگل اکاؤنٹ · Email' : 'فون نمبر · Phone'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          textDirection: TextDirection.ltr,
          keyboardType: isEmail
              ? TextInputType.emailAddress
              : TextInputType.phone,
          decoration: InputDecoration(
            labelText: isEmail ? 'Email' : 'Phone number',
          ),
          validator: _validate,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(88, 48)),
          onPressed: _submit,
          child: const Text('Link'),
        ),
      ],
    );
  }
}
