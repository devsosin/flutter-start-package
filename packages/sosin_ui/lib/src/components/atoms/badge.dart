import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class SosinBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;

  const SosinBadge({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final sosinColors = Theme.of(context).extension<SosinColors>();
    final bg = backgroundColor ?? sosinColors?.primary.withOpacity(0.1) ?? Colors.blue.withOpacity(0.1);
    final txt = textColor ?? sosinColors?.primary ?? Colors.blue;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      decoration: ShapeDecoration(
        color: bg,
        shape: const StadiumBorder(),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.0,
          fontWeight: FontWeight.w600,
          color: txt,
        ),
      ),
    );
  }
}
