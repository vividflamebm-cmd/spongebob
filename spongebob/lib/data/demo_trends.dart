import 'package:spongebob/models/trend.dart';

abstract final class DemoTrends {
  static const rangeLabel = '14 - 20 Aug';

  static const week = [
    TrendPoint(dayLabel: 'Thu', reads: 5, hardnessPpm: 108),
    TrendPoint(dayLabel: 'Fri', reads: 7, hardnessPpm: 114),
    TrendPoint(dayLabel: 'Sat', reads: 4, hardnessPpm: 104),
    TrendPoint(dayLabel: 'Sun', reads: 6, hardnessPpm: 116),
    TrendPoint(dayLabel: 'Mon', reads: 8, hardnessPpm: 121),
    TrendPoint(dayLabel: 'Tue', reads: 3, hardnessPpm: 110),
    TrendPoint(dayLabel: 'Wed', reads: 6, hardnessPpm: 118),
  ];

  static const headlineHardness = 118;
  static const headlineChangePercent = 5.4;

  static const meter = [
    MeterEntry(
      label: '1 Aug',
      value: '8412.4',
      unit: 'm³',
      sub: '',
      fill: 0.92,
    ),
    MeterEntry(
      label: '6 Jul',
      value: '8410.3',
      unit: 'm³',
      sub: '',
      fill: 0.68,
    ),
    MeterEntry(
      label: 'Between',
      value: '2140',
      unit: 'L',
      sub: '26 days',
      fill: 0,
    ),
    MeterEntry(
      label: 'Per day',
      value: '82',
      unit: 'L',
      sub: '3 people',
      fill: 0,
    ),
  ];

  static const reads = 41;
  static const readsPerDay = 6;
  static const averageGrade = 72;
  static const averageGradeDelta = 4;
  static const soapSavedMl = 340;
}
