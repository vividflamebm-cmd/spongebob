import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/analyte.dart';

/// Analyte row on the read breakdown: name, value, a scale with the healthy
/// band shaded, and the reading's marker sitting on it.
class RangeBar extends StatelessWidget {
  const RangeBar({super.key, required this.analyte});

  final Analyte analyte;

  @override
  Widget build(BuildContext context) {
    final outOfRange = !analyte.inRange;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(child: Text(analyte.name, style: AppText.cardTitle)),
            Text(
              analyte.valueLabel,
              style: AppText.cardTitle.copyWith(
                fontSize: 16,
                color: outOfRange ? AppColors.amber : AppColors.ink,
              ),
            ),
            const SizedBox(width: 3),
            Text(analyte.unit, style: AppText.unit),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 18,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              const markerSize = 15.0;
              final markerLeft = (analyte.position * width - markerSize / 2)
                  .clamp(0.0, width - markerSize);
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 6,
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.track,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                  Positioned(
                    left: analyte.targetStart * width,
                    width: (analyte.targetEnd - analyte.targetStart) * width,
                    top: 6,
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.violet.withValues(alpha: 0.32),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                  Positioned(
                    left: markerLeft,
                    top: 1,
                    child: Container(
                      width: markerSize,
                      height: markerSize,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: outOfRange ? AppColors.amber : AppColors.ink,
                          width: 2.4,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: Text('0', style: AppText.sub.copyWith(fontSize: 10)),
            ),
            Text(
              analyte.targetLabel,
              style: AppText.sub.copyWith(fontSize: 10),
            ),
            Expanded(
              child: Text(
                _formatScale(analyte.scaleMax),
                textAlign: TextAlign.right,
                style: AppText.sub.copyWith(fontSize: 10),
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatScale(double value) =>
      value >= 10 ? value.toStringAsFixed(0) : value.toStringAsFixed(2);
}
