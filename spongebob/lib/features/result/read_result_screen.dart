import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/features/result/widgets/breakdown_card.dart';
import 'package:spongebob/features/result/widgets/comparison_tiles.dart';
import 'package:spongebob/features/result/widgets/result_hero.dart';
import 'package:spongebob/models/water_reading.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/gradient_button.dart';
import 'package:spongebob/shared/widgets/top_bar.dart';

/// Read result — the graded outcome of a finished capture.
class ReadResultScreen extends StatelessWidget {
  const ReadResultScreen({super.key, required this.reading});

  final WaterReading reading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.gutter,
                AppDimens.sm,
                AppDimens.gutter,
                0,
              ),
              child: TopBar(
                leading: CircleIconButton(
                  icon: Icons.close_rounded,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                caption:
                    '${reading.readLabel} · ${reading.durationSeconds} s',
                trailing: CircleIconButton(
                  icon: Icons.ios_share_rounded,
                  onTap: () => AppRoutes.showSoon(context, 'Sharing'),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppDimens.gutter,
                  AppDimens.ms,
                  AppDimens.gutter,
                  AppDimens.xl,
                ),
                children: [
                  ResultHero(reading: reading),
                  const SizedBox(height: AppDimens.ms),
                  BreakdownCard(
                    analytes: reading.analytes,
                    onShowRanges: () =>
                        AppRoutes.showSoon(context, 'Healthy ranges'),
                  ),
                  const SizedBox(height: AppDimens.ms),
                  ComparisonTiles(reading: reading),
                  const SizedBox(height: AppDimens.lg),
                  GradientButton(
                    label: 'Tune my plan to this read',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () {
                      Navigator.of(context).maybePop();
                      AppRoutes.showSoon(context, 'Re-tuning the plan');
                    },
                  ),
                  const SizedBox(height: AppDimens.md),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
