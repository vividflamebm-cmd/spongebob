import 'package:spongebob/features/sensor/sensor_screen.dart';
import 'package:spongebob/features/account/account.dart';
import 'package:flutter/material.dart';
import 'package:spongebob/features/account/account_screen.dart';
import 'package:spongebob/shared/widgets/gradient_button.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/data/demo_household.dart';
import 'package:spongebob/features/household/widgets/cartridge_card.dart';
import 'package:spongebob/features/household/widgets/member_row.dart';
import 'package:spongebob/features/household/widgets/preference_row.dart';
import 'package:spongebob/features/household/widgets/profile_header.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/section_header.dart';
import 'package:spongebob/shared/widgets/stat_tile.dart';

/// Household — the account, its hardware and the people the plan is tuned for.
class HouseholdScreen extends StatefulWidget {
  const HouseholdScreen({super.key, this.onBack, this.personal});
  final Widget? personal;
  final VoidCallback? onBack;

  @override
  State<HouseholdScreen> createState() => _HouseholdScreenState();
}

class _HouseholdScreenState extends State<HouseholdScreen> {
  bool _hardWaterAlerts = true;
  bool _weeklyDigest = true;
  bool _shareZoneData = false;

  @override
  Widget build(BuildContext context) {
    final scope = AccountScope.of(context);
    final accounts = scope?.accounts;
    final account = scope?.account;
    const profile = DemoHousehold.profile;
    const device = DemoHousehold.device;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppDimens.gutter,
          AppDimens.md,
          AppDimens.gutter,
          AppDimens.xxl * 2.4,
        ),
        children: [
          ProfileHeader(onBack: widget.onBack),
          const SizedBox(height: AppDimens.md),
          if (accounts != null)
            GradientButton(
              label: account == null
                  ? 'Sign in or create account'
                  : 'Manage account',
              icon: Icons.person_outline_rounded,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      AccountScreen(accounts: accounts, account: account),
                ),
              ),
            )
          else
            const Text(
              'Sign-in unavailable. You can still explore the demo.',
              style: AppText.body,
            ),
          const SizedBox(height: 24),
          if (account != null)
            widget.personal ?? const SizedBox.shrink()
          else ...[
            const SensorButton(),
            const SectionHeader(label: 'Sample household'),
            const SizedBox(height: 14),
            StatTileRow(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.sm,
                vertical: AppDimens.md,
              ),
              tiles: [
                StatTile(
                  label: 'Reads',
                  value: '${profile.totalReads}',
                  labelFirst: false,
                  align: CrossAxisAlignment.center,
                ),
                StatTile(
                  label: 'Avg score',
                  value: '${profile.averageGrade}',
                  labelFirst: false,
                  align: CrossAxisAlignment.center,
                ),
                StatTile(
                  label: 'Days on',
                  value: '${profile.daysOn}',
                  labelFirst: false,
                  align: CrossAxisAlignment.center,
                ),
              ],
            ),
            const SizedBox(height: AppDimens.ms),
            CartridgeCard(
              cartridge: DemoHousehold.cartridge,
              onOrder: () => AppRoutes.showSoon(context, 'Refill ordering'),
            ),
            const SizedBox(height: AppDimens.lg),
            SectionHeader(
              label: 'Device · 1',
              actionLabel: 'Add +',
              onAction: () => AppRoutes.openPairSensor(context),
            ),
            const SizedBox(height: AppDimens.ms),
            AppCard(
              padding: EdgeInsets.zero,
              child: IconListRow(
                icon: Icons.sensors_rounded,
                iconBackground: AppColors.violetWash,
                iconForeground: AppColors.violetDeep,
                title: device.name,
                subtitle: device.detail,
                onTap: () => AppRoutes.openPairSensor(context),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${device.batteryPercent}%',
                      style: AppText.body.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppDimens.sm),
            AppCard(
              padding: EdgeInsets.zero,
              child: IconListRow(
                icon: Icons.water_damage_outlined,
                title: 'Saved taps',
                subtitle: DemoHousehold.savedTaps.join(', ').toLowerCase(),
                onTap: () => AppRoutes.showSoon(context, 'Saved taps'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${DemoHousehold.savedTaps.length}',
                      style: AppText.body.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: AppColors.faint,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppDimens.lg),
            SectionHeader(
              label: 'Household',
              actionLabel: 'Manage',
              onAction: () => AppRoutes.showSoon(context, 'Household members'),
            ),
            const SizedBox(height: AppDimens.ms),
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: AppDimens.xs),
              child: Column(
                children: [
                  for (var i = 0; i < DemoHousehold.members.length; i++) ...[
                    if (i > 0)
                      const Divider(
                        indent: AppDimens.md,
                        endIndent: AppDimens.md,
                      ),
                    MemberRow(
                      member: DemoHousehold.members[i],
                      onTap: () => AppRoutes.showSoon(
                        context,
                        DemoHousehold.members[i].name,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppDimens.lg),
            const SectionHeader(label: 'Preferences'),
            const SizedBox(height: AppDimens.ms),
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: AppDimens.sm),
              child: Column(
                children: [
                  PreferenceRow(
                    title: 'Hard water alerts',
                    subtitle: 'Ping me when hardness jumps 10 ppm',
                    value: _hardWaterAlerts,
                    onChanged: (v) => setState(() => _hardWaterAlerts = v),
                  ),
                  const Divider(indent: AppDimens.md, endIndent: AppDimens.md),
                  PreferenceRow(
                    title: 'Weekly digest',
                    subtitle: 'Sunday summary of reads and swaps',
                    value: _weeklyDigest,
                    onChanged: (v) => setState(() => _weeklyDigest = v),
                  ),
                  const Divider(indent: AppDimens.md, endIndent: AppDimens.md),
                  PreferenceRow(
                    title: 'Share zone data',
                    subtitle: 'Anonymous averages for Zone 48',
                    value: _shareZoneData,
                    onChanged: (v) => setState(() => _shareZoneData = v),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
