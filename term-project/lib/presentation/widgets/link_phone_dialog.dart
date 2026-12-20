import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/services/auth_service.dart';
import '../../domain/validation/contact_validation.dart';
import '../catalog.dart';

/// Asks for a phone number, then for the code sent to it.
///
/// Closes with null when the account is secured, or with the reason it was
/// not. Wrong input is shown here and can be corrected.
///
/// The dialog owns its controller. The caller must not dispose one after
/// `showDialog` returns: the closing animation still uses it.
class LinkPhoneDialog extends StatefulWidget {
  const LinkPhoneDialog({super.key, required this.auth});

  final AuthService auth;

  @override
  State<LinkPhoneDialog> createState() => _LinkPhoneDialogState();
}

class _LinkPhoneDialogState extends State<LinkPhoneDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  /// The number the code was sent to. Null in the first step.
  String? _sentTo;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_formKey.currentState!.validate()) return;
    final text = _controller.text.trim();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final Account? account;
      if (_sentTo == null) {
        account = await widget.auth.sendCode(toInternational(text));
      } else {
        account = await widget.auth.confirmCode(text);
      }
      if (!mounted) return;
      if (account != null) return Navigator.pop(context);
      _controller.clear();
      setState(() {
        _busy = false;
        _sentTo = text;
      });
    } on AuthFailure catch (e) {
      if (!mounted) return;
      if (e.reason == AuthFailureReason.alreadyUsed) {
        return Navigator.pop(context, e.reason);
      }
      setState(() {
        _busy = false;
        _error = e.reason.urdu;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCode = _sentTo != null;
    return AlertDialog(
      title: Text(isCode ? 'کوڈ لکھیں · SMS code' : 'فون نمبر · Phone'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              key: ValueKey(isCode), // Starts the second step without errors.
              controller: _controller,
              enabled: !_busy,
              autofocus: isCode,
              textDirection: TextDirection.ltr,
              keyboardType: isCode ? TextInputType.number : TextInputType.phone,
              decoration: InputDecoration(
                labelText: isCode ? '6-digit code' : 'Phone number',
                hintText: isCode ? '123456' : '03XXXXXXXXX',
                helperText: isCode ? 'کوڈ $_sentTo پر بھیجا گیا' : null,
                hintTextDirection: TextDirection.ltr,
                errorText: _error,
                errorMaxLines: 3,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(isCode ? 6 : 11),
              ],
              autovalidateMode: AutovalidateMode.onUnfocus,
              onFieldSubmitted: (_) => _submit(),
              validator: isCode ? validateSmsCode : validatePakistaniMobile,
            ),
            if (_busy)
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: LinearProgressIndicator(),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, AuthFailureReason.cancelled),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(88, 48)),
          onPressed: _busy ? null : _submit,
          child: Text(isCode ? 'Confirm' : 'Send code'),
        ),
      ],
    );
  }
}
