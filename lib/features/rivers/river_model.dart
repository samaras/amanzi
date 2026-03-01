class River {
  final String id;
  final String name;
  final double lengthKm;
  final List<String> provinces;
  final HealthStatus healthStatus;
  final double flowRateM3s;
  final List<String> majorDams;
  final int pollutionIndex; // 0-100
  final String description;
  final List<String> tributaries;

  River({
    required this.id,
    required this.name,
    required this.lengthKm,
    required this.provinces,
    required this.healthStatus,
    required this.flowRateM3s,
    required this.majorDams,
    required this.pollutionIndex,
    required this.description,
    required this.tributaries,
  });
}

enum HealthStatus { excellent, good, fair, poor, critical }
