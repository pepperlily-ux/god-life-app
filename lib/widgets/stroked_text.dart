import 'package:flutter/material.dart';

class StrokedText extends StatelessWidget {
  const StrokedText(
    this.text, {
    super.key,
    required this.style,
    this.strokeWidth = 0.8,
    this.strokeColor = Colors.black,
    this.textAlign = TextAlign.start,
  });

  final String text;
  final TextStyle style;
  final double strokeWidth;
  final Color strokeColor;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          text,
          textAlign: textAlign,
          style: style.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..color = strokeColor,
          ),
        ),
        Text(
          text,
          textAlign: textAlign,
          style: style,
        ),
      ],
    );
  }
}
