import 'package:spongebob/models/household.dart';
import 'package:spongebob/models/setup_step.dart';

abstract final class DemoHousehold {
  static const profile = HouseholdProfile(
    name: 'Mara Reyes',
    initials: 'MR',
    subtitle: 'Household 3 · Zone 48',
    totalReads: 41,
    averageGrade: 72,
    daysOn: 218,
  );

  static const cartridge = Cartridge(
    name: 'Jug cartridge',
    percentLeft: 38,
    filteredLitres: 68,
    remainingLitres: 42,
    replaceBy: '9 Sep',
  );

  static const device = DeviceInfo(
    name: 'Tapline S1',
    detail: 'FW 2.4.1 · synced 6 min ago',
    batteryPercent: 82,
  );

  static const savedTaps = [
    'Kitchen cold',
    'Bathroom',
    'Shower',
    'Garden',
  ];

  static const members = [
    HouseholdMember(
      initials: 'MR',
      name: 'Mara',
      note: 'Sensitive skin · fine hair',
      showerMinutes: 8,
      isOwner: true,
    ),
    HouseholdMember(
      initials: 'JR',
      name: 'Jon',
      note: 'No flags · coarse hair',
      showerMinutes: 11,
    ),
    HouseholdMember(
      initials: 'EL',
      name: 'Ella',
      note: 'Eczema · age 6',
      showerMinutes: 5,
    ),
  ];
}

abstract final class DemoSetup {
  static const deviceName = 'Tapline S1';
  static const deviceAddress = '3F:A2:9C';
  static const signalDbm = -48;
  static const supplyName = 'Municipal supply';
  static const supplyDetail = 'Zone 48 · Reservoir 12';
  static const stepIndex = 2;
  static const stepCount = 3;

  static const steps = [
    SetupStep(
      title: 'Probe rinsed',
      detail: 'Kitchen cold · 2 rinses · 7:28',
      state: SetupStepState.done,
    ),
    SetupStep(
      title: 'Baseline calibration',
      detail: '68% · 2 min left · 1413 µS/cm',
      state: SetupStepState.active,
      progress: 0.68,
    ),
    SetupStep(
      title: 'First full read',
      detail: 'Dip 35 s · cup filled',
      state: SetupStepState.locked,
    ),
  ];
}
