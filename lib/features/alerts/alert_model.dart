enum AlertType {
  floodWarning,
  restrictionChange,
  lowDamLevel,
  maintenanceNotice,
  qualityAdvisory,
  rainfallAlert,
}

enum AlertSeverity { low, medium, high, critical }

class WaterAlert {
  final String id;
  final String title;
  final String body;
  final AlertType type;
  final AlertSeverity severity;
  final List<String> affectedAreas;
  final DateTime timestamp;
  bool isRead;

  WaterAlert({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.severity,
    required this.affectedAreas,
    required this.timestamp,
    this.isRead = false,
  });
}
