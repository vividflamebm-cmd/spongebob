import 'package:spongebob/features/sensor/sensor_screen.dart';
import 'package:flutter/material.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/data/demo_readings.dart';
import 'package:spongebob/models/water_reading.dart';
import 'package:spongebob/navigation/app_routes.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/gradient_button.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/screen_header.dart';
import 'package:spongebob/shared/widgets/section_header.dart';
import 'package:spongebob/shared/widgets/water_dial.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenProfile});
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    const reading = DemoReadings.latest;
    void results() => AppRoutes.openResult(context, reading: reading);
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 26),
        children: [
          ScreenHeader(
            caption: 'Wednesday, August 20',
            title: 'My water',
            onOpenProfile: onOpenProfile,
          ),
          const SizedBox(height: 32),
          WaterDial(score: reading.grade, onTap: results),
          const SizedBox(height: 24),
          Text(
            '${reading.band.label} water',
            textAlign: TextAlign.center,
            style: AppText.cardTitle,
          ),
          const SizedBox(height: 4),
          Text(
            '${reading.tap} · ${reading.minutesAgo} min ago',
            textAlign: TextAlign.center,
            style: AppText.body,
          ),
          const SizedBox(height: 22),
          GradientButton(
            label: 'New reading',
            icon: Icons.document_scanner_outlined,
            onPressed: () => AppRoutes.openLiveRead(context),
          ),
          const SensorButton(),
          SectionHeader(
            label: 'Latest results',
            actionLabel: 'See all',
            onAction: results,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ReadingMetric(
                  icon: Icons.diamond_outlined,
                  color: const Color(0xFFFF772A),
                  highlight: const Color(0xFFFFDD73),
                  label: 'Hardness',
                  value: '${reading.hardnessPpm}',
                  unit: 'ppm',
                  onTap: results,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ReadingMetric(
                  icon: Icons.science_outlined,
                  color: const Color(0xFF009794),
                  highlight: const Color(0xFF65FDC3),
                  label: 'Chlorine',
                  value: '${reading.chlorineMgL}',
                  unit: 'mg/L',
                  onTap: results,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ReadingMetric extends StatelessWidget {
  const ReadingMetric({
    super.key,
    required this.icon,
    required this.color,
    required this.highlight,
    required this.label,
    required this.value,
    required this.unit,
    required this.onTap,
  });
  final IconData icon;
  final Color color, highlight;
  final String label, value, unit;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => AppCard(
    onTap: onTap,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconTile(
          icon: icon,
          foreground: color,
          background: highlight,
          size: 36,
        ),
        const SizedBox(height: 10),
        Text(label, style: AppText.cardTitle.copyWith(fontSize: 14)),
        const SizedBox(height: 5),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text.rich(
            TextSpan(
              text: value,
              style: AppText.metric.copyWith(fontSize: 23),
              children: [
                TextSpan(
                  text: ' $unit',
                  style: AppText.body.copyWith(letterSpacing: 0),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
