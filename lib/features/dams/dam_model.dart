class Dam {
  final String id;
  final String name;
  final String province;
  final double latitude;
  final double longitude;
  final double capacityMcm;
  final double currentLevelPercent;
  final double currentVolumeMcm;
  final int builtYear;
  final double catchmentAreaKm2;
  final String primaryRiver;
  final Map<String, double> historicalLevels; // key: YYYY-MM
  final DateTime lastUpdated;

  Dam({
    required this.id,
    required this.name,
    required this.province,
    required this.latitude,
    required this.longitude,
    required this.capacityMcm,
    required this.currentLevelPercent,
    required this.currentVolumeMcm,
    required this.builtYear,
    required this.catchmentAreaKm2,
    required this.primaryRiver,
    required this.historicalLevels,
    required this.lastUpdated,
  });
}
