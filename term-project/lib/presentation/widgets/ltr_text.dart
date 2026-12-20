import 'package:flutter/material.dart';

/// Numbers with units ("38° / 24°", "22 km/h") and English captions. Without
/// this, the right-to-left layout would show their parts in reverse order.
class LtrText extends StatelessWidget {
  const LtrText(this.text, {super.key, this.style, this.textAlign});

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: style,
    textDirection: TextDirection.ltr,
    textAlign: textAlign ?? TextAlign.right,
    overflow: TextOverflow.ellipsis,
    maxLines: 2,
  );
}
