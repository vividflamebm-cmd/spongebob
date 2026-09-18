import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/models/analyte.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/range_bar.dart';
import 'package:spongebob/shared/widgets/section_header.dart';

/// Every measured constituent with its healthy band.
class BreakdownCard extends StatelessWidget {
  const BreakdownCard({
    super.key,
    required this.analytes,
    this.onShowRanges,
  });

  final List<Analyte> analytes;
  final VoidCallback? onShowRanges;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppDimens.md),
      child: Column(
        children: [
          SectionHeader(
            label: 'Breakdown',
            actionLabel: 'Ranges',
            onAction: onShowRanges,
          ),
          const SizedBox(height: AppDimens.md),
          for (var i = 0; i < analytes.length; i++) ...[
            if (i > 0) const SizedBox(height: AppDimens.lg),
            RangeBar(analyte: analytes[i]),
          ],
        ],
      ),
    );
  }
}
