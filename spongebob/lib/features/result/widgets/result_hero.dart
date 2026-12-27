import 'package:flutter/material.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/water_reading.dart';
import 'package:spongebob/shared/widgets/water_dial.dart';
import 'package:spongebob/shared/widgets/app_card.dart';

class ResultHero extends StatelessWidget {
  const ResultHero({super.key, required this.reading});
  final WaterReading reading;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      const SizedBox(height: 10),
      WaterDial(score: reading.grade, size: 176),
      const SizedBox(height: 22),
      Text('${reading.band.label} water', style: AppText.title),
      const SizedBox(height: 5),
      Text(
        '${reading.tap} · ${reading.dayLabel} at ${reading.takenAtLabel}',
        style: AppText.body,
      ),
      Text(
        '${reading.gradeDelta >= 0 ? "+" : ""}${reading.gradeDelta} points since last reading',
        style: AppText.body,
      ),
      const SizedBox(height: 20),
      AppCard(
        child: Column(
          children: [
            for (final (label, value) in [
              ('Hardness', reading.hardnessLabel),
              ('Chlorine', '${reading.chlorineMgL} mg/L'),
              ('pH', '${reading.ph}'),
              ('Dissolved solids', '${reading.tdsPpm} ppm'),
            ])
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  children: [
                    Expanded(child: Text(label, style: AppText.body)),
                    Text(value, style: AppText.cardTitle),
                  ],
                ),
              ),
          ],
        ),
      ),
    ],
  );
}
