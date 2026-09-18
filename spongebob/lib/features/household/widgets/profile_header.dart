import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/household.dart';
import 'package:spongebob/shared/widgets/initials_avatar.dart';
import 'package:spongebob/shared/widgets/top_bar.dart';

/// Avatar, account name and the settings entry point.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.profile, this.onSettings});

  final HouseholdProfile profile;
  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InitialsAvatar(profile.initials, size: 56),
        const SizedBox(width: AppDimens.ms),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                profile.name,
                style: AppText.display.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 2),
              Text(profile.subtitle, style: AppText.sub),
            ],
          ),
        ),
        CircleIconButton(
          icon: Icons.settings_outlined,
          onTap: onSettings,
        ),
      ],
    );
  }
}
