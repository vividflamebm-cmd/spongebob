import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_text.dart';

/// The tab-screen header: a tracked caption over a large display title, with
/// optional actions parked on the right.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.caption,
    required this.title,
    this.trailing,
  });

  final String caption;
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(caption.toUpperCase(), style: AppText.label),
              const SizedBox(height: 6),
              Text(title, style: AppText.display),
            ],
          ),
        ),
        if (trailing != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: trailing,
          ),
      ],
    );
  }
}
