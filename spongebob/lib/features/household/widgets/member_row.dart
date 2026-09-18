import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/household.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/initials_avatar.dart';

/// A person with their shower budget.
class MemberRow extends StatelessWidget {
  const MemberRow({super.key, required this.member, this.onTap});

  final HouseholdMember member;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return IconListRow(
      title: member.name,
      subtitle: member.note,
      onTap: onTap,
      leading: InitialsAvatar(
        member.initials,
        highlighted: member.isOwner,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.md,
        vertical: AppDimens.ms + 2,
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${member.showerMinutes} min',
            style: AppText.metric.copyWith(fontSize: 16),
          ),
          Text('SHOWER', style: AppText.label.copyWith(fontSize: 8)),
        ],
      ),
    );
  }
}
