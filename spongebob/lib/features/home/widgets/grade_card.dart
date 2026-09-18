import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/features/home/widgets/hardness_scale.dart';
import 'package:spongebob/models/water_reading.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/gauge_ring.dart';
import 'package:spongebob/shared/widgets/metric_column.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

/// Headline card on the home screen: grade ring, hardness verdict and the four
/// channel columns.
class GradeCard extends StatelessWidget {
  const GradeCard({super.key, required this.reading, this.onTap});

  final WaterReading reading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(
        AppDimens.md,
        AppDimens.lg,
        AppDimens.md,
        AppDimens.ms,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GaugeRing(
                progress: reading.grade / 100,
                size: 104,
                stroke: 10,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${reading.grade}',
                      style: AppText.display.copyWith(fontSize: 33),
                    ),
                    Text('GRADE', style: AppText.label.copyWith(fontSize: 8.5)),
                  ],
                ),
              ),
              const SizedBox(width: AppDimens.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PillBadge(
                      reading.band.label,
                      tone: PillTone.amber,
                      dot: true,
                    ),
                    const SizedBox(height: 10),
                    Text(reading.hardnessLabel, style: AppText.title),
                    const SizedBox(height: 4),
                    Text(
                      '${reading.tap} · read ${reading.minutesAgo} min ago',
                      style: AppText.sub,
                    ),
                    const SizedBox(height: 12),
                    HardnessScale(band: reading.band),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimens.ms),
            child: Divider(),
          ),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: MetricColumn(
                    label: 'Hardness',
                    value: '${reading.hardnessPpm}',
                    note: '+${reading.hardnessDeltaPpm} ppm',
                    noteColor: AppColors.danger,
                  ),
                ),
                const VerticalDivider(width: 1, color: AppColors.hairline),
                Expanded(
                  child: MetricColumn(
                    label: 'Chlorine',
                    value: reading.chlorineMgL.toStringAsFixed(2),
                    note: 'strip · 3d',
                  ),
                ),
                const VerticalDivider(width: 1, color: AppColors.hairline),
                Expanded(
                  child: MetricColumn(
                    label: 'pH',
                    value: reading.ph.toStringAsFixed(1),
                    note: 'strip · 3d',
                  ),
                ),
                const VerticalDivider(width: 1, color: AppColors.hairline),
                Expanded(
                  child: MetricColumn(
                    label: 'TDS',
                    value: '${reading.tdsPpm}',
                    note: '+${reading.tdsDelta}',
                    noteColor: AppColors.danger,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
