import 'package:flutter/material.dart';

import '../../domain/services/auth_service.dart';

/// The Google photo. Without one, or without internet, the initials.
class AccountAvatar extends StatelessWidget {
  const AccountAvatar({super.key, required this.account});

  /// A guest, or null before the first sign-in, gets an icon.
  final Account? account;

  static const _size = 52.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initials = initialsOf(account?.name ?? account?.contact);
    final fallback = Center(
      child: initials.isEmpty
          ? const Icon(Icons.person_outline)
          : Text(
              initials,
              textScaler: TextScaler.noScaling, // The circle does not grow.
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
    final photoUrl = account?.photoUrl;
    return ExcludeSemantics(
      child: ClipOval(
        child: Container(
          width: _size,
          height: _size,
          color: theme.colorScheme.primaryContainer,
          child: photoUrl == null
              ? fallback
              : Image.network(
                  photoUrl,
                  fit: BoxFit.cover,
                  frameBuilder: (_, photo, frame, _) =>
                      frame == null ? fallback : photo,
                  errorBuilder: (_, _, _) => fallback,
                ),
        ),
      ),
    );
  }
}

/// "Saqib Ali Bedar" becomes SB.
String initialsOf(String? name) {
  final words = (name ?? '').trim().split(RegExp(r'\s+'))
    ..removeWhere((w) => w.isEmpty);
  if (words.isEmpty) return '';
  final first = words.first.characters.first;
  if (words.length == 1) return first.toUpperCase();
  // The invisible character keeps Urdu letters from joining into a word.
  return '$first\u200c${words.last.characters.first}'.toUpperCase();
}
