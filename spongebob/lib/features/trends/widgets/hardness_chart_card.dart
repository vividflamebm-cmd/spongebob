import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/trend.dart';
import 'package:spongebob/shared/painters/trend_chart_painter.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

/// Reads per day with the hardness line over the top.
class HardnessChartCard extends StatelessWidget {
  const HardnessChartCard({
    super.key,
    required this.points,
    required this.headlineHardness,
    required this.changePercent,
  });

  final List<TrendPoint> points;
  final int headlineHardness;
  final double changePercent;

  @override
  Widget build(BuildContext context) {
    final rising = changePercent >= 0;
    return AppCard(
      padding: const EdgeInsets.all(AppDimens.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HARDNESS · ${points.length} DAYS',
            style: AppText.label,
          ),
          const SizedBox(height: AppDimens.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$headlineHardness',
                style: AppText.display.copyWith(fontSize: 36),
              ),
              const SizedBox(width: 4),
              Text('ppm', style: AppText.unit.copyWith(fontSize: 13)),
              const Spacer(),
              PillBadge(
                '${rising ? '↑' : '↓'} ${changePercent.abs()}%',
                tone: rising ? PillTone.danger : PillTone.success,
              ),
            ],
          ),
          const SizedBox(height: AppDimens.lg),
          SizedBox(
            height: 150,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => CustomPaint(
                size: Size.infinite,
                painter: TrendChartPainter(points: points, animation: value),
              ),
            ),
          ),
          const SizedBox(height: AppDimens.sm),
          Row(
            children: [
              for (var i = 0; i < points.length; i++)
                Expanded(
                  child: Text(
                    points[i].dayLabel,
                    textAlign: TextAlign.center,
                    style: AppText.sub.copyWith(
                      fontSize: 10,
                      fontWeight: i == points.length - 1
                          ? FontWeight.w800
                          : FontWeight.w500,
                      color: i == points.length - 1
                          ? AppColors.ink
                          : AppColors.muted,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimens.md),
          const Row(
            children: [
              _Legend(color: AppColors.teal, label: 'Reads'),
              SizedBox(width: AppDimens.md),
              _Legend(color: AppColors.amber, label: 'Hardness ppm'),
            ],
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppText.sub.copyWith(fontSize: 10.5)),
      ],
    );
  }
}
