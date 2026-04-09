import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class SosinEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Widget? actionButton;

  const SosinEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.actionButton,
  });

  @override
  Widget build(BuildContext context) {
    final sosinColors = Theme.of(context).extension<SosinColors>();
    final textColor = sosinColors?.text ?? Colors.black87;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 64.0,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 24.0), // Spacing: 24
            Text(
              title,
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8.0), // Spacing: 8
            Text(
              description,
              style: TextStyle(
                fontSize: 14.0,
                color: textColor.withOpacity(0.6),
              ),
              textAlign: TextAlign.center,
            ),
            if (actionButton != null) ...[
              const SizedBox(height: 32.0), // Spacing: 32
              actionButton!,
            ],
          ],
        ),
      ),
    );
  }
}
