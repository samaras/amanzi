import 'dart:math';
import 'package:intl/intl.dart';

import 'dam_model.dart';

class DamRepository {
  static final Random _rng = Random(42);

  static List<Dam> loadDams() {
    final now = DateTime.now();
    List<Dam> dams = [
      Dam(
        id: 'vaal',
        name: 'Vaal Dam',
        province: 'Gauteng/Free State',
        latitude: -26.9833,
        longitude: 27.8833,
        capacityMcm: 2536,
        currentLevelPercent: 0.542,
        currentVolumeMcm: 2536 * 0.542,
        builtYear: 1938,
        catchmentAreaKm2: 000, // placeholder
        primaryRiver: 'Vaal River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'hartbeespoort',
        name: 'Hartbeespoort Dam',
        province: 'North West',
        latitude: -25.7864,
        longitude: 27.8406,
        capacityMcm: 206,
        currentLevelPercent: 0.38,
        currentVolumeMcm: 206 * 0.38,
        builtYear: 1923,
        catchmentAreaKm2: 000,
        primaryRiver: 'Crocodile River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'sterkfontein',
        name: 'Sterkfontein Dam',
        province: 'Free State',
        latitude: -28.3833,
        longitude: 28.9833,
        capacityMcm: 2617,
        currentLevelPercent: 0.75,
        currentVolumeMcm: 2617 * 0.75,
        builtYear: 1980,
        catchmentAreaKm2: 000,
        primaryRiver: 'Wilge River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'teewaterskloof',
        name: 'Theewaterskloof',
        province: 'Western Cape',
        latitude: -34.15,
        longitude: 19.0,
        capacityMcm: 480,
        currentLevelPercent: 0.62,
        currentVolumeMcm: 480 * 0.62,
        builtYear: 1977,
        catchmentAreaKm2: 000,
        primaryRiver: 'Sonderend River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'gariep',
        name: 'Gariep Dam',
        province: 'Free State',
        latitude: -30.4489,
        longitude: 25.3939,
        capacityMcm: 5341,
        currentLevelPercent: 0.88,
        currentVolumeMcm: 5341 * 0.88,
        builtYear: 1971,
        catchmentAreaKm2: 000,
        primaryRiver: 'Orange River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'vanderkloof',
        name: 'Vanderkloof Dam',
        province: 'Free State/Northern Cape',
        latitude: -30.6347,
        longitude: 24.1861,
        capacityMcm: 3171,
        currentLevelPercent: 0.53,
        currentVolumeMcm: 3171 * 0.53,
        builtYear: 1977,
        catchmentAreaKm2: 000,
        primaryRiver: 'Orange River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'pongolapoort',
        name: 'Pongolapoort',
        province: 'KwaZulu-Natal',
        latitude: -27.15,
        longitude: 32.0,
        capacityMcm: 2285,
        currentLevelPercent: 0.41,
        currentVolumeMcm: 2285 * 0.41,
        builtYear: 1973,
        catchmentAreaKm2: 000,
        primaryRiver: 'Phongolo River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'bloemhof',
        name: 'Bloemhof Dam',
        province: 'Free State',
        latitude: -27.5,
        longitude: 25.8,
        capacityMcm: 1269,
        currentLevelPercent: 0.29,
        currentVolumeMcm: 1269 * 0.29,
        builtYear: 1970,
        catchmentAreaKm2: 000,
        primaryRiver: 'Vaal River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'katse',
        name: 'Katse Dam',
        province: 'Lesotho/SA',
        latitude: -29.2544,
        longitude: 28.5869,
        capacityMcm: 1950,
        currentLevelPercent: 0.67,
        currentVolumeMcm: 1950 * 0.67,
        builtYear: 1997,
        catchmentAreaKm2: 000,
        primaryRiver: 'Malibamatso River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
      Dam(
        id: 'loskop',
        name: 'Loskop Dam',
        province: 'Mpumalanga',
        latitude: -25.6,
        longitude: 29.2,
        capacityMcm: 361,
        currentLevelPercent: 0.44,
        currentVolumeMcm: 361 * 0.44,
        builtYear: 1930,
        catchmentAreaKm2: 000,
        primaryRiver: 'Olifants River',
        historicalLevels: _generateHistory(),
        lastUpdated: now,
      ),
    ];
    return dams;
  }

  static Map<String, double> _generateHistory() {
    final now = DateTime.now();
    final Map<String, double> data = {};
    for (int i = 0; i < 12; i++) {
      final dt = DateTime(now.year, now.month - i, 1);
      data[DateFormat('yyyy-MM').format(dt)] = 0.3 + _rng.nextDouble() * 0.7;
    }
    return data;
  }
}
