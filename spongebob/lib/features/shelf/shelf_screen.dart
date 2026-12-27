import 'package:spongebob/shared/widgets/screen_header.dart';
import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';

import 'package:spongebob/data/demo_products.dart';
import 'package:spongebob/data/demo_readings.dart';

import 'package:spongebob/features/shelf/widgets/top_pick_card.dart';
import 'package:spongebob/models/product.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/choice_chips_row.dart';
import 'package:spongebob/shared/widgets/product_row.dart';
import 'package:spongebob/shared/widgets/section_header.dart';

/// Shelf match — every product scored against the current water.
class ShelfScreen extends StatefulWidget {
  const ShelfScreen({super.key, this.onOpenProfile});

  final VoidCallback? onOpenProfile;
  @override
  State<ShelfScreen> createState() => _ShelfScreenState();
}

class _ShelfScreenState extends State<ShelfScreen> {
  int _filter = 0;

  static const _categories = ProductCategory.values;

  List<String> get _labels => [
    'All ${DemoProducts.shelfSize}',
    for (final category in _categories) category.label,
  ];

  /// The top pick already has its own card above the list.
  List<Product> get _visible {
    final rest = DemoProducts.shelf
        .where((p) => p != DemoProducts.topPick)
        .toList();
    if (_filter == 0) return rest;
    return rest.where((p) => p.category == _categories[_filter - 1]).toList();
  }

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
              title: "Shelf",
              caption: 'Matched to ${reading.hardnessPpm} ppm',
              onOpenProfile: widget.onOpenProfile,
            ),
          ),
          const SizedBox(height: 16),
          ChoiceChipsRow(
            labels: _labels,
            selectedIndex: _filter,
            onSelected: (index) => setState(() => _filter = index),
          ),
          const SizedBox(height: AppDimens.md),
          if (_filter == 0 ||
              _categories[_filter - 1] == DemoProducts.topPick.category) ...[
            Padding(
              padding: gutter,
              child: const SectionHeader(label: 'Top pick'),
            ),
            const SizedBox(height: AppDimens.ms),
            Padding(
              padding: gutter,
              child: TopPickCard(
                product: DemoProducts.topPick,
                onTap: () =>
                    AppRoutes.showSoon(context, DemoProducts.topPick.name),
              ),
            ),
            const SizedBox(height: AppDimens.lg),
          ],
          for (final product in _visible)
            Padding(
              padding: gutter.copyWith(bottom: AppDimens.ms),
              child: ProductRow(
                product: product,
                compact: true,
                onTap: () => AppRoutes.showSoon(context, product.name),
              ),
            ),
        ],
      ),
    );
  }
}
