import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/data/demo_household.dart';
import 'package:spongebob/data/demo_plan.dart';
import 'package:spongebob/data/demo_products.dart';
import 'package:spongebob/data/demo_readings.dart';
import 'package:spongebob/features/home/widgets/best_window_card.dart';
import 'package:spongebob/features/home/widgets/device_status_card.dart';
import 'package:spongebob/features/home/widgets/grade_card.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/initials_avatar.dart';
import 'package:spongebob/shared/widgets/product_row.dart';
import 'package:spongebob/shared/widgets/screen_header.dart';
import 'package:spongebob/shared/widgets/section_header.dart';

/// Today's water — the landing tab.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenPlan,
    required this.onOpenShelf,
    required this.onOpenProfile,
  });

  final VoidCallback onOpenPlan;
  final VoidCallback onOpenShelf;
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    const reading = DemoReadings.latest;
    final shelfPreview = DemoProducts.shelf.take(2).toList();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppDimens.gutter,
          AppDimens.sm,
          AppDimens.gutter,
          AppDimens.xxl * 2.4,
        ),
        children: [
          ScreenHeader(
            caption: 'Tue 20 Aug · Kitchen line',
            title: "Today's water",
            trailing: Row(
              children: [
                NotificationButton(
                  count: 2,
                  onTap: () => AppRoutes.showSoon(context, 'Alerts'),
                ),
                const SizedBox(width: AppDimens.sm),
                InitialsAvatar(
                  DemoHousehold.profile.initials,
                  onTap: onOpenProfile,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.md),
          GradeCard(
            reading: reading,
            onTap: () => AppRoutes.openResult(context),
          ),
          const SizedBox(height: AppDimens.ms),
          DeviceStatusCard(
            name: '${DemoHousehold.device.name} checker',
            detail: 'Paired · ${reading.number} reads this week',
            batteryPercent: DemoHousehold.device.batteryPercent,
            onTap: () => AppRoutes.openPairSensor(context),
          ),
          const SizedBox(height: AppDimens.lg),
          SectionHeader(
            label: "Today's calls · ${DemoPlan.callsToday}",
            actionLabel: 'See all',
            onAction: onOpenPlan,
          ),
          const SizedBox(height: AppDimens.ms),
          BestWindowCard(
            title: DemoPlan.bestWindowTitle,
            stats: DemoPlan.bestWindowStats,
            onTap: onOpenPlan,
          ),
          const SizedBox(height: AppDimens.lg),
          SectionHeader(
            label: 'Shelf match · ${DemoProducts.shelfSize} products',
            actionLabel: 'See all',
            onAction: onOpenShelf,
          ),
          const SizedBox(height: AppDimens.ms),
          for (final product in shelfPreview) ...[
            ProductRow(product: product, onTap: onOpenShelf),
            const SizedBox(height: AppDimens.ms),
          ],
        ],
      ),
    );
  }
}
