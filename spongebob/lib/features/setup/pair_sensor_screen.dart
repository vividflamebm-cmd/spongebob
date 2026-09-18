import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/data/demo_household.dart';
import 'package:spongebob/features/setup/widgets/device_preview_card.dart';
import 'package:spongebob/features/setup/widgets/setup_timeline.dart';
import 'package:spongebob/features/setup/widgets/step_progress.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/choice_chips_row.dart';
import 'package:spongebob/shared/widgets/gradient_button.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/section_header.dart';
import 'package:spongebob/shared/widgets/top_bar.dart';

/// Pair sensor — step 2 of onboarding: find the probe, pick the tap and let it
/// calibrate.
class PairSensorScreen extends StatefulWidget {
  const PairSensorScreen({super.key});

  @override
  State<PairSensorScreen> createState() => _PairSensorScreenState();
}

class _PairSensorScreenState extends State<PairSensorScreen> {
  int _samplePoint = 0;

  static const _tapIcons = <IconData?>[
    Icons.water_drop_outlined,
    Icons.bathtub_outlined,
    Icons.shower_outlined,
    Icons.local_florist_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    const gutter = EdgeInsets.symmetric(horizontal: AppDimens.gutter);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: gutter.copyWith(top: AppDimens.sm),
              child: TopBar(
                leading: CircleIconButton(
                  icon: Icons.chevron_left_rounded,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                caption:
                    'Setup · ${DemoSetup.stepIndex} of ${DemoSetup.stepCount}',
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: AppDimens.lg),
                children: [
                  const Padding(
                    padding: gutter,
                    child: Text('Pair sensor', style: AppText.display),
                  ),
                  const SizedBox(height: AppDimens.md),
                  const Padding(
                    padding: gutter,
                    child: StepProgress(
                      total: DemoSetup.stepCount,
                      current: DemoSetup.stepIndex,
                    ),
                  ),
                  const SizedBox(height: AppDimens.lg),
                  const Padding(
                    padding: gutter,
                    child: DevicePreviewCard(
                      deviceName: DemoSetup.deviceName,
                      address: DemoSetup.deviceAddress,
                      signalDbm: DemoSetup.signalDbm,
                    ),
                  ),
                  const SizedBox(height: AppDimens.lg),
                  const Padding(
                    padding: gutter,
                    child: SectionHeader(label: 'Sample point'),
                  ),
                  const SizedBox(height: AppDimens.ms),
                  ChoiceChipsRow(
                    labels: DemoHousehold.savedTaps,
                    icons: _tapIcons,
                    selectedIndex: _samplePoint,
                    onSelected: (index) => setState(() => _samplePoint = index),
                  ),
                  const SizedBox(height: AppDimens.ms),
                  Padding(
                    padding: gutter,
                    child: AppCard(
                      padding: EdgeInsets.zero,
                      child: IconListRow(
                        icon: Icons.place_outlined,
                        iconBackground: AppColors.tealWash,
                        iconForeground: AppColors.tealDeep,
                        title: DemoSetup.supplyName,
                        subtitle: DemoSetup.supplyDetail,
                        onTap: () =>
                            AppRoutes.showSoon(context, 'Supply details'),
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          size: 20,
                          color: AppColors.faint,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.lg),
                  const Padding(
                    padding: gutter,
                    child: SetupTimeline(steps: DemoSetup.steps),
                  ),
                ],
              ),
            ),
            Padding(
              padding: gutter.copyWith(
                top: AppDimens.sm,
                bottom: AppDimens.md,
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: SecondaryButton(
                      label: 'Later',
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                  ),
                  const SizedBox(width: AppDimens.ms),
                  Expanded(
                    flex: 3,
                    child: GradientButton(
                      label: 'Continue',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () {
                        Navigator.of(context).maybePop();
                        AppRoutes.openLiveRead(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
