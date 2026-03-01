import 'rainfall_model.dart';

class RainfallRepository {
  static List<RainfallData> loadData() {
    final regions = ['Gauteng', 'Western Cape', 'KZN', 'Free State', 'Limpopo'];
    final now = DateTime.now();
    List<RainfallData> data = [];
    for (var region in regions) {
      for (int m = 1; m <= 12; m++) {
        final currentMm = 50 + (m * 10) + (regions.indexOf(region) * 5);
        final avg1y = 45 + (m * 9);
        data.add(
          RainfallData(
            region: region,
            month: m,
            year: now.year,
            rainfallMm: currentMm.toDouble(),
            historicalAverageMm: avg1y.toDouble(),
            percentOfAverage: currentMm / avg1y,
          ),
        );
      }
    }
    return data;
  }

  static List<RainfallData> tenYearAverages(String region) {
    final now = DateTime.now();
    List<RainfallData> data = [];
    for (int m = 1; m <= 12; m++) {
      final avg10 = 40 + (m * 8);
      data.add(
        RainfallData(
          region: region,
          month: m,
          year: now.year - 5, // placeholder
          rainfallMm: avg10.toDouble(),
          historicalAverageMm: avg10.toDouble(),
          percentOfAverage: 1.0,
        ),
      );
    }
    return data;
  }
}
