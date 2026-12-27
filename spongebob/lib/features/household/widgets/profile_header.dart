import 'package:spongebob/features/account/account.dart';
import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';

import 'package:spongebob/shared/widgets/initials_avatar.dart';
import 'package:spongebob/shared/widgets/top_bar.dart';

/// Avatar, account name and the return control.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final account = AccountScope.of(context)?.account;
    return Row(
      children: [
        InitialsAvatar(account?.initials ?? 'G', size: 56),
        const SizedBox(width: AppDimens.ms),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                account?.name ?? 'Guest',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.display.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 2),
              Text(
                account?.email ?? 'TapLine demo',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.sub,
              ),
            ],
          ),
        ),
        if (onBack != null)
          Tooltip(
            message: 'Close profile',
            child: CircleIconButton(icon: Icons.close_rounded, onTap: onBack),
          ),
      ],
    );
  }
}
