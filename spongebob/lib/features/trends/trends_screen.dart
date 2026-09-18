import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/data/demo_trends.dart';
import 'package:spongebob/features/trends/widgets/hardness_chart_card.dart';
import 'package:spongebob/features/trends/widgets/meter_card.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/choice_chips_row.dart';
import 'package:spongebob/shared/widgets/screen_header.dart';
import 'package:spongebob/shared/widgets/section_header.dart';
import 'package:spongebob/shared/widgets/stat_tile.dart';
import 'package:spongebob/shared/widgets/top_bar.dart';

/// Water trends — history across the week, month or year.
class TrendsScreen extends StatefulWidget {
  const TrendsScreen({super.key});

  @override
  State<TrendsScreen> createState() => _TrendsScreenState();
}

class _TrendsScreenState extends State<TrendsScreen> {
  int _range = 0;

  static const _labels = ['Week', 'Month', 'Year', 'Compare'];
  static const _icons = <IconData?>[
    null,
    null,
    null,
    Icons.compare_arrows_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    const gutter = EdgeInsets.symmetric(horizontal: AppDimens.gutter);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.only(
          top: AppDimens.sm,
          bottom: AppDimens.xxl * 2.4,
        ),
        children: [
          Padding(
            padding: gutter,
            child: ScreenHeader(
              caption: DemoTrends.rangeLabel,
              title: 'Trends',
              trailing: CircleIconButton(
                icon: Icons.calendar_today_rounded,
                onTap: () => AppRoutes.showSoon(context, 'Date picker'),
              ),
            ),
          ),
          const SizedBox(height: AppDimens.md),
          ChoiceChipsRow(
            labels: _labels,
            icons: _icons,
            selectedIndex: _range,
            onSelected: (index) {
              setState(() => _range = index);
              if (index > 0) {
                AppRoutes.showSoon(context, '${_labels[index]} view');
              }
            },
          ),
          const SizedBox(height: AppDimens.md),
          const Padding(
            padding: gutter,
            child: HardnessChartCard(
              points: DemoTrends.week,
              headlineHardness: DemoTrends.headlineHardness,
              changePercent: DemoTrends.headlineChangePercent,
            ),
          ),
          const SizedBox(height: AppDimens.ms),
          const Padding(
            padding: gutter,
            child: StatTileRow(
              tiles: [
                StatTile(
                  label: 'Reads',
                  value: '${DemoTrends.reads}',
                  sub: '${DemoTrends.readsPerDay} per day',
                ),
                StatTile(
                  label: 'Avg grade',
                  value: '${DemoTrends.averageGrade}',
                  sub: '+${DemoTrends.averageGradeDelta} vs last',
                ),
                StatTile(
                  label: 'Soap saved',
                  value: '${DemoTrends.soapSavedMl}',
                  sub: 'mL this week',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.lg),
          Padding(
            padding: gutter,
            child: SectionHeader(
              label: 'Meter',
              actionLabel: 'Add entry +',
              onAction: () => AppRoutes.showSoon(context, 'Meter entry'),
            ),
          ),
          const SizedBox(height: AppDimens.ms),
          const Padding(
            padding: gutter,
            child: MeterCard(entries: DemoTrends.meter),
          ),
        ],
      ),
    );
  }
}
