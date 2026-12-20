import 'dart:io';

import 'package:flutter/material.dart';

/// A photo from the phone's storage, or [placeholder] when there is none or
/// the file is missing.
class ProblemPhoto extends StatelessWidget {
  const ProblemPhoto({
    super.key,
    required this.path,
    required this.width,
    required this.height,
    required this.placeholder,
  });

  final String? path;
  final double width;
  final double height;
  final Widget placeholder;

  @override
  Widget build(BuildContext context) {
    final path = this.path;
    if (path == null) return placeholder;
    return Semantics(
      image: true,
      label: 'مسئلے کی تصویر',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          File(path),
          width: width,
          height: height,
          fit: BoxFit.cover,
          // Decoded no larger than shown, to keep long lists light.
          cacheHeight: (height * MediaQuery.devicePixelRatioOf(context))
              .round(),
          errorBuilder: (_, _, _) => placeholder,
        ),
      ),
    );
  }
}
