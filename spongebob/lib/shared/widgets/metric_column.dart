import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';

/// One of the four channel columns under the grade ring on the home screen.
class MetricColumn extends StatelessWidget {
  const MetricColumn({
    super.key,
    required this.label,
    required this.value,
    required this.note,
    this.noteColor = AppColors.muted,
  });

  final String label;
  final String value;
  final String note;
  final Color noteColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label.toUpperCase(),
          style: AppText.label.copyWith(fontSize: 9, letterSpacing: 1.1),
        ),
        const SizedBox(height: 6),
        Text(value, style: AppText.metric),
        const SizedBox(height: 3),
        Text(
          note,
          style: AppText.sub.copyWith(fontSize: 10.5, color: noteColor),
        ),
      ],
    );
  }
}
