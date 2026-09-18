import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';

/// Rounded track with a gradient (or solid) fill.
class ThinProgressBar extends StatelessWidget {
  const ThinProgressBar({
    super.key,
    required this.value,
    this.height = 6,
    this.gradient = AppColors.brandGradient,
    this.color,
    this.trackColor = AppColors.track,
  });

  final double value;
  final double height;
  final Gradient gradient;
  final Color? color;
  final Color trackColor;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(height);
    return ClipRRect(
      borderRadius: radius,
      child: Stack(
        children: [
          Container(height: height, color: trackColor),
          FractionallySizedBox(
            widthFactor: value.clamp(0.0, 1.0),
            child: Container(
              height: height,
              decoration: BoxDecoration(
                color: color,
                gradient: color == null ? gradient : null,
                borderRadius: radius,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dashed capacity bar used for the plan's dose and budget rows.
class SegmentedBar extends StatelessWidget {
  const SegmentedBar({
    super.key,
    required this.total,
    required this.filled,
    this.height = 7,
    this.gradient = AppColors.brandGradient,
    this.color,
    this.trackColor = AppColors.track,
  });

  final int total;
  final int filled;
  final double height;
  final Gradient gradient;
  final Color? color;
  final Color trackColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          children: List.generate(total, (index) {
            final active = index < filled;
            final t = total <= 1 ? 0.0 : index / (total - 1);
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index == total - 1 ? 0 : 3),
                child: Container(
                  height: height,
                  decoration: BoxDecoration(
                    color: active
                        ? (color ?? _sampleGradient(t))
                        : trackColor,
                    borderRadius: BorderRadius.circular(height),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Color _sampleGradient(double t) {
    final colors = gradient.colors;
    if (colors.length == 1) return colors.first;
    return Color.lerp(colors.first, colors.last, t) ?? colors.first;
  }
}

/// Two stacked comparison bars — what is in use today versus what is picked.
class ComparisonBar extends StatelessWidget {
  const ComparisonBar({
    super.key,
    required this.label,
    required this.value,
    required this.highlighted,
  });

  final String label;
  final int value;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 52,
          child: Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
              color: AppColors.muted,
            ),
          ),
        ),
        Expanded(
          child: ThinProgressBar(
            value: value / 100,
            height: 7,
            color: highlighted ? null : AppColors.faint,
          ),
        ),
        SizedBox(
          width: 34,
          child: Text(
            '$value',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: highlighted ? AppColors.ink : AppColors.muted,
            ),
          ),
        ),
      ],
    );
  }
}
