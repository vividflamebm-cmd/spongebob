import 'package:spongebob/features/account/account.dart';
import 'package:flutter/material.dart';

import 'package:spongebob/shared/widgets/initials_avatar.dart';

import 'package:spongebob/core/theme/app_text.dart';

/// The tab-screen header: a tracked caption over a large display title, with
/// optional actions parked on the right.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.caption,
    required this.title,
    this.onOpenProfile,
  });

  final String caption;
  final String title;
  final VoidCallback? onOpenProfile;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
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
        if (onOpenProfile != null)
          Semantics(
            button: true,
            label: 'Open profile',
            child: InitialsAvatar(
              AccountScope.of(context)?.account?.initials ?? 'G',
              size: 46,
              onTap: onOpenProfile,
            ),
          ),
      ],
    );
  }
}
