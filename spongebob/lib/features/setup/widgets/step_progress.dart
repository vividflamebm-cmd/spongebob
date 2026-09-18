import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';

/// Three-segment onboarding progress rule under the title.
class StepProgress extends StatelessWidget {
  const StepProgress({
    super.key,
    required this.total,
    required this.current,
  });

  final int total;

  /// 1-based.
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < total; i++)
          Expanded(
            child: Container(
              height: 3,
              margin: EdgeInsets.only(right: i == total - 1 ? 0 : 8),
              decoration: BoxDecoration(
                color: i < current ? AppColors.ink : AppColors.track,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
      ],
    );
  }
}
