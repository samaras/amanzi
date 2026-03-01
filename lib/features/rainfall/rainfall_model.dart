class RainfallData {
  final String region;
  final int month;
  final int year;
  final double rainfallMm;
  final double historicalAverageMm;
  final double percentOfAverage; // rainfallMm / historicalAverageMm

  RainfallData({
    required this.region,
    required this.month,
    required this.year,
    required this.rainfallMm,
    required this.historicalAverageMm,
    required this.percentOfAverage,
  });
}
