import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/household.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/gauge_ring.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

/// Filter jug life with a one-tap refill.
class CartridgeCard extends StatelessWidget {
  const CartridgeCard({super.key, required this.cartridge, this.onOrder});

  final Cartridge cartridge;
  final VoidCallback? onOrder;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppDimens.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GaugeRing(
            progress: cartridge.percentLeft / 100,
            size: 96,
            stroke: 9,
            colors: const [AppColors.amber, Color(0xFFE9C271)],
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${cartridge.percentLeft}%',
                  style: AppText.display.copyWith(fontSize: 24),
                ),
                Text('LEFT', style: AppText.label.copyWith(fontSize: 8.5)),
              ],
            ),
          ),
          const SizedBox(width: AppDimens.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  cartridge.name,
                  style: AppText.title.copyWith(fontSize: 17),
                ),
                const SizedBox(height: AppDimens.ms),
                _Row(label: 'Filtered', value: '${cartridge.filteredLitres} L'),
                _Row(
                  label: 'Remaining',
                  value: '${cartridge.remainingLitres} L',
                ),
                _Row(label: 'Replace by', value: cartridge.replaceBy),
                const SizedBox(height: AppDimens.ms),
                GestureDetector(
                  onTap: onOrder,
                  child: const PillBadge(
                    'Order refill',
                    tone: PillTone.amber,
                    icon: Icons.shopping_cart_outlined,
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

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppText.body)),
          Text(
            value,
            style: AppText.body.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
