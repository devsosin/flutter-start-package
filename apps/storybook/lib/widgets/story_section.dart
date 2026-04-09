import 'package:flutter/material.dart';
import 'package:sosin_ui/sosin_ui.dart';

class StorySection extends StatelessWidget {
  final String title;
  final String description;
  final Widget child;
  final Widget? trailing;

  const StorySection({
    super.key,
    required this.title,
    required this.description,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final sosinColors = Theme.of(context).extension<SosinColors>();
    final textColor = sosinColors?.text ?? Colors.black87;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: textColor,
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
        const SizedBox(height: 6),
        Text(
          description,
          style: TextStyle(
            fontSize: 13,
            color: textColor.withOpacity(0.6),
            height: 1.4,
          ),
        ),
        const SizedBox(height: 20),
        child,
        const SizedBox(height: 16),
        Divider(color: Colors.grey.shade200, thickness: 1),
      ],
    );
  }
}
