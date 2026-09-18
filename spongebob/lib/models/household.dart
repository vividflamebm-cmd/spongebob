/// A person in the household, with the skin and hair flags that tune their
/// product matches.
class HouseholdMember {
  const HouseholdMember({
    required this.initials,
    required this.name,
    required this.note,
    required this.showerMinutes,
    this.isOwner = false,
  });

  final String initials;
  final String name;
  final String note;
  final int showerMinutes;
  final bool isOwner;
}

/// A paired piece of hardware.
class DeviceInfo {
  const DeviceInfo({
    required this.name,
    required this.detail,
    required this.batteryPercent,
  });

  final String name;
  final String detail;
  final int batteryPercent;
}

/// Filter jug cartridge life.
class Cartridge {
  const Cartridge({
    required this.name,
    required this.percentLeft,
    required this.filteredLitres,
    required this.remainingLitres,
    required this.replaceBy,
  });

  final String name;
  final int percentLeft;
  final int filteredLitres;
  final int remainingLitres;
  final String replaceBy;
}

/// The account header on the profile screen.
class HouseholdProfile {
  const HouseholdProfile({
    required this.name,
    required this.initials,
    required this.subtitle,
    required this.totalReads,
    required this.averageGrade,
    required this.daysOn,
  });

  final String name;
  final String initials;
  final String subtitle;
  final int totalReads;
  final int averageGrade;
  final int daysOn;
}
