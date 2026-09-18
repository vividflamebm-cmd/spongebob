import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/setup_step.dart';
import 'package:spongebob/shared/widgets/progress_bars.dart';

/// Calibration checklist with a connector running between the markers.
class SetupTimeline extends StatelessWidget {
  const SetupTimeline({super.key, required this.steps});

  final List<SetupStep> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          _TimelineRow(
            step: steps[i],
            index: i,
            isLast: i == steps.length - 1,
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.step,
    required this.index,
    required this.isLast,
  });

  final SetupStep step;
  final int index;
  final bool isLast;

  Color get _markerColor => switch (step.state) {
        SetupStepState.done => AppColors.tealWash,
        SetupStepState.active => AppColors.blue,
        SetupStepState.locked => AppColors.surfaceAlt,
      };

  Color get _markerForeground => switch (step.state) {
        SetupStepState.done => AppColors.tealDeep,
        SetupStepState.active => Colors.white,
        SetupStepState.locked => AppColors.faint,
      };

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 26,
            child: Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _markerColor,
                    shape: BoxShape.circle,
                  ),
                  child: switch (step.state) {
                    SetupStepState.done => Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: _markerForeground,
                      ),
                    SetupStepState.active => Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: _markerForeground,
                        ),
                      ),
                    SetupStepState.locked => Icon(
                        Icons.lock_outline_rounded,
                        size: 13,
                        color: _markerForeground,
                      ),
                  },
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 1.5, color: AppColors.hairline),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppDimens.ms),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppDimens.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: AppText.cardTitle.copyWith(
                      color: step.state == SetupStepState.locked
                          ? AppColors.muted
                          : AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(step.detail, style: AppText.sub),
                  if (step.progress != null) ...[
                    const SizedBox(height: AppDimens.sm),
                    ThinProgressBar(value: step.progress!, height: 5),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
