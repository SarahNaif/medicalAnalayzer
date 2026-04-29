import 'package:flutter/material.dart';

/// Text plus a thin forward chevron (avoids ASCII `->` in copy).
class CtaLabelWithArrow extends StatelessWidget {
  const CtaLabelWithArrow(
    this.text, {
    super.key,
    this.textStyle,
    this.iconSize = 14,
    this.gap = 6,
  });

  final String text;
  final TextStyle? textStyle;
  final double iconSize;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final dir = Directionality.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text, style: textStyle),
        SizedBox(width: gap),
        Icon(
          Icons.arrow_forward_ios,
          size: iconSize,
          textDirection: dir,
        ),
      ],
    );
  }
}
