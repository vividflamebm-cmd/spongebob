import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/data/demo_plan.dart';
import 'package:spongebob/data/demo_products.dart';
import 'package:spongebob/data/demo_readings.dart';

import 'package:spongebob/features/plan/widgets/routine_setting_card.dart';
import 'package:spongebob/features/plan/widgets/shelf_match_summary.dart';
import 'package:spongebob/models/routine.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/choice_chips_row.dart';
import 'package:spongebob/shared/widgets/screen_header.dart';
import 'package:spongebob/shared/widgets/section_header.dart';

/// Usage plan — every routine retuned to the latest read.
class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key, this.onOpenProfile, required this.onOpenShelf});

  final VoidCallback onOpenShelf;

  final VoidCallback? onOpenProfile;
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
      : DemoPlan.settings.where((s) => s.area == _areas[_filter - 1]).toList();

  @override
  Widget build(BuildContext context) {
    const reading = DemoReadings.latest;
    const gutter = EdgeInsets.symmetric(horizontal: AppDimens.gutter);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.only(
          top: AppDimens.lg,
          bottom: AppDimens.xxl,
        ),
        children: [
          Padding(
            padding: gutter,
            child: ScreenHeader(
              caption:
                  'Tuned to ${reading.readLabel.toLowerCase()} · ${reading.takenAtLabel}',
              title: 'Plan',
              onOpenProfile: widget.onOpenProfile,
            ),
          ),
          const SizedBox(height: AppDimens.md),
          ChoiceChipsRow(
            labels: _labels,
            selectedIndex: _filter,
            onSelected: (index) => setState(() => _filter = index),
          ),
          const SizedBox(height: AppDimens.md),
          const Padding(
            padding: gutter,
            child: SectionHeader(label: "Today's routines"),
          ),
          const SizedBox(height: 14),
          for (final setting in _visible)
            Padding(
              padding: gutter.copyWith(bottom: AppDimens.ms),
              child: RoutineSettingCard(
                setting: setting,
                onTap: () => AppRoutes.showSoon(context, setting.name),
              ),
            ),
          if (_filter == 0)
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
        ],
      ),
    );
  }
}
