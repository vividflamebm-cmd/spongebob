import 'package:spongebob/models/analyte.dart';
import 'package:spongebob/models/sensor_channel.dart';
import 'package:spongebob/models/water_reading.dart';

/// Sample readings. A real build would stream these off the S1 probe; the demo
/// keeps the numbers from the concept so every screen lines up.
abstract final class DemoReadings {
  static const latest = WaterReading(
    number: 12,
    tap: 'Kitchen cold',
    takenAtLabel: '07:37',
    dayLabel: '20 Aug',
    minutesAgo: 6,
    durationSeconds: 45,
    grade: 74,
    gradeDelta: 3,
    hardnessPpm: 118,
    hardnessDeltaPpm: 6,
    band: HardnessBand.moderate,
    chlorineMgL: 0.42,
    ph: 7.4,
    tdsPpm: 214,
    tdsDelta: 11,
    channelCount: 4,
    safeToDrink: true,
    hoursSinceLastRead: 4,
    zoneDeltaPpm: -11,
    zoneName: 'Zone 48',
    zoneHomes: 41,
    analytes: [
      Analyte(
        name: 'Calcium',
        value: 92,
        unit: 'ppm',
        scaleMax: 150,
        targetLow: 20,
        targetHigh: 70,
        targetLabel: 'target 20 - 70',
      ),
      Analyte(
        name: 'Magnesium',
        value: 26,
        unit: 'ppm',
        scaleMax: 60,
        targetLow: 13,
        targetHigh: 36,
        targetLabel: 'target 13 - 36',
      ),
      Analyte(
        name: 'Free chlorine',
        value: 0.42,
        unit: 'mg/L',
        scaleMax: 1.0,
        targetLow: 0.2,
        targetHigh: 0.6,
        targetLabel: 'target 0.2 - 0.6',
      ),
      Analyte(
        name: 'Iron',
        value: 0.03,
        unit: 'mg/L',
        scaleMax: 0.30,
        targetLow: 0,
        targetHigh: 0.10,
        targetLabel: 'target under 0.10',
      ),
    ],
  );

  /// Channel states part way through a live capture, matching the concept's
  /// 23 second mark.
  static const liveChannels = [
    SensorChannel(
      name: 'Conductivity',
      unit: 'µS/cm',
      status: ChannelStatus.locked,
      value: '428',
      progress: 1,
    ),
    SensorChannel(
      name: 'Temperature',
      unit: '°C',
      status: ChannelStatus.locked,
      value: '14.6',
      progress: 1,
    ),
    SensorChannel(
      name: 'Hardness',
      unit: 'ppm',
      status: ChannelStatus.settling,
      value: '114',
      progress: 0.62,
    ),
    SensorChannel(
      name: 'TDS',
      unit: 'ppm',
      status: ChannelStatus.queued,
      value: null,
      progress: 0,
    ),
  ];

  static const sampleWindowSeconds = 20;
  static const probeTemperatureC = 14.6;
  static const probeDriftC = 0.1;
  static const probeDepthMm = 18;
}
