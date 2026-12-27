import 'package:flutter/material.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

class DevicePreviewCard extends StatelessWidget {
  const DevicePreviewCard({
    super.key,
    required this.deviceName,
    required this.address,
    required this.signalDbm,
  });

  final String deviceName;
  final String address;
  final int signalDbm;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: EdgeInsets.zero,
    child: IconListRow(
      icon: Icons.sensors_rounded,
      title: deviceName,
      subtitle: '$address · $signalDbm dBm',
      trailing: const PillBadge('Found', tone: PillTone.teal, dot: true),
    ),
  );
}
