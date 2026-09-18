import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/data/demo_plan.dart';
import 'package:spongebob/data/demo_products.dart';
import 'package:spongebob/data/demo_readings.dart';
import 'package:spongebob/features/plan/widgets/routine_highlight_card.dart';
import 'package:spongebob/features/plan/widgets/routine_setting_card.dart';
import 'package:spongebob/features/plan/widgets/shelf_match_summary.dart';
import 'package:spongebob/models/routine.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/choice_chips_row.dart';
import 'package:spongebob/shared/widgets/screen_header.dart';
import 'package:spongebob/shared/widgets/section_header.dart';
import 'package:spongebob/shared/widgets/top_bar.dart';

/// Usage plan — every routine retuned to the latest read.
class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key, required this.onOpenShelf});

  final VoidCallback onOpenShelf;

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  int _filter = 0;

  static const _areas = RoutineArea.values;

  List<String> get _labels => [
        'All ${DemoPlan.settings.length}',
        for (final area in _areas) area.label,
      ];

  List<RoutineSetting> get _visible => _filter == 0
      ? DemoPlan.settings
      : DemoPlan.settings
          .where((s) => s.area == _areas[_filter - 1])
          .toList();

  @override
  Widget build(BuildContext context) {
    const reading = DemoReadings.latest;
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
              caption:
                  'Tuned to ${reading.readLabel.toLowerCase()} · ${reading.takenAtLabel}',
              title: 'Plan',
              trailing: CircleIconButton(
                icon: Icons.refresh_rounded,
                onTap: () => AppRoutes.showSoon(context, 'Re-tuning'),
              ),
            ),
          ),
          const SizedBox(height: AppDimens.md),
          ChoiceChipsRow(
            labels: _labels,
            selectedIndex: _filter,
            onSelected: (index) => setState(() => _filter = index),
          ),
          const SizedBox(height: AppDimens.md),
          Padding(
            padding: gutter,
            child: RoutineHighlightCard(
              highlight: DemoPlan.highlight,
              onTap: () => AppRoutes.showSoon(context, 'Routine detail'),
            ),
          ),
          const SizedBox(height: AppDimens.ms),
          Padding(
            padding: gutter,
            child: ShelfMatchSummary(
              productCount: DemoProducts.shelfSize,
              swaps: DemoProducts.suggestedSwaps,
              averageMatch: DemoProducts.averageMatch,
              topMatch: DemoProducts.topPick.match,
              onTap: widget.onOpenShelf,
            ),
          ),
          const SizedBox(height: AppDimens.lg),
          Padding(
            padding: gutter,
            child: SectionHeader(
              label: 'Settings today',
              actionLabel: 'Edit',
              onAction: () => AppRoutes.showSoon(context, 'Editing the plan'),
            ),
          ),
          const SizedBox(height: AppDimens.ms),
          for (final setting in _visible)
            Padding(
              padding: gutter.copyWith(bottom: AppDimens.ms),
              child: RoutineSettingCard(
                setting: setting,
                onTap: () => AppRoutes.showSoon(context, setting.name),
              ),
            ),
        ],
      ),
    );
  }
}
