import 'alert_model.dart';

class AlertRepository {
  static List<WaterAlert> loadAlerts() {
    final now = DateTime.now();
    return [
      WaterAlert(
        id: 'a1',
        title: 'Flood warning in Alexandra Township',
        body:
            'Heavy rains expected; residents in Alexandra Township should move to higher ground.',
        type: AlertType.floodWarning,
        severity: AlertSeverity.high,
        affectedAreas: ['Alexandra Township'],
        timestamp: now.subtract(const Duration(hours: 1)),
      ),
      WaterAlert(
        id: 'a2',
        title: 'Flood warning in Diepsloot',
        body:
            'River levels rising after storms; Diepsloot is at risk of flash flooding.',
        type: AlertType.floodWarning,
        severity: AlertSeverity.high,
        affectedAreas: ['Diepsloot'],
        timestamp: now.subtract(const Duration(hours: 2)),
      ),
      WaterAlert(
        id: 'a3',
        title: 'Vaal Dam levels below 50%',
        body:
            'Current storage at 49% capacity; conservation measures recommended.',
        type: AlertType.lowDamLevel,
        severity: AlertSeverity.medium,
        affectedAreas: ['Vaal Dam'],
        timestamp: now.subtract(const Duration(days: 1, hours: 3)),
      ),
      WaterAlert(
        id: 'a4',
        title: 'Joburg Level 1 restrictions take effect',
        body:
            'Water usage restrictions Level 1 now enforced across Johannesburg.',
        type: AlertType.restrictionChange,
        severity: AlertSeverity.medium,
        affectedAreas: ['Johannesburg'],
        timestamp: now.subtract(const Duration(days: 1, hours: 6)),
      ),
      WaterAlert(
        id: 'a5',
        title: 'Algae bloom advisory Hartbeespoort',
        body:
            'Water quality advisory issued due to algae bloom in Hartbeespoort Dam.',
        type: AlertType.qualityAdvisory,
        severity: AlertSeverity.low,
        affectedAreas: ['Hartbeespoort'],
        timestamp: now.subtract(const Duration(days: 2)),
      ),
      WaterAlert(
        id: 'a6',
        title: 'Rand Water scheduled maintenance',
        body:
            'Service will be offline Sat 2am–6am for maintenance; expect low pressure.',
        type: AlertType.maintenanceNotice,
        severity: AlertSeverity.low,
        affectedAreas: ['Rand Water Supply'],
        timestamp: now.subtract(const Duration(days: 3)),
      ),
      WaterAlert(
        id: 'a7',
        title: 'Heavy rainfall warning for Gauteng',
        body: 'Weekend storms likely; avoid low-lying areas.',
        type: AlertType.rainfallAlert,
        severity: AlertSeverity.high,
        affectedAreas: ['Gauteng'],
        timestamp: now.subtract(const Duration(hours: 12)),
      ),
      WaterAlert(
        id: 'a8',
        title: 'Ekurhuleni upgrades to Level 2 restrictions',
        body: 'New restrictions announced due to supply constraints.',
        type: AlertType.restrictionChange,
        severity: AlertSeverity.medium,
        affectedAreas: ['Ekurhuleni'],
        timestamp: now.subtract(const Duration(days: 1, hours: 2)),
      ),
      // additional mock alerts to reach ~15
      WaterAlert(
        id: 'a9',
        title: 'Minor flood advisory Soweto',
        body: 'Localised floods in Soweto streets after heavy rains.',
        type: AlertType.floodWarning,
        severity: AlertSeverity.low,
        affectedAreas: ['Soweto'],
        timestamp: now.subtract(const Duration(days: 4)),
      ),
      WaterAlert(
        id: 'a10',
        title: 'Maintenance at Vaal Pump Station',
        body: 'Intermittent outages expected Wednesday 9–11am.',
        type: AlertType.maintenanceNotice,
        severity: AlertSeverity.low,
        affectedAreas: ['Vaal Pump Station'],
        timestamp: now.subtract(const Duration(days: 2, hours: 5)),
      ),
      WaterAlert(
        id: 'a11',
        title: 'Water quality advisory – Randfontein',
        body: 'Boil water before consumption due to turbidity.',
        type: AlertType.qualityAdvisory,
        severity: AlertSeverity.medium,
        affectedAreas: ['Randfontein'],
        timestamp: now.subtract(const Duration(days: 5)),
      ),
      WaterAlert(
        id: 'a12',
        title: 'Rainfall alert – Eastern Cape',
        body: 'Flooding possible along coast; stay tuned for updates.',
        type: AlertType.rainfallAlert,
        severity: AlertSeverity.medium,
        affectedAreas: ['Eastern Cape'],
        timestamp: now.subtract(const Duration(days: 1, hours: 8)),
      ),
      WaterAlert(
        id: 'a13',
        title: 'Quality advisory – Bloemfontein',
        body: 'E. coli detected; avoid tap water.',
        type: AlertType.qualityAdvisory,
        severity: AlertSeverity.critical,
        affectedAreas: ['Bloemfontein'],
        timestamp: now.subtract(const Duration(hours: 20)),
      ),
      WaterAlert(
        id: 'a14',
        title: 'Flood warning – Vaal River banks',
        body: 'High flow rates expected; stay clear of riverbanks.',
        type: AlertType.floodWarning,
        severity: AlertSeverity.high,
        affectedAreas: ['Vaal River'],
        timestamp: now.subtract(const Duration(hours: 3)),
      ),
      WaterAlert(
        id: 'a15',
        title: 'Restriction change – Cape Town Level 3',
        body: 'Cape Town moves to Level 3 due to drought.',
        type: AlertType.restrictionChange,
        severity: AlertSeverity.high,
        affectedAreas: ['Cape Town'],
        timestamp: now.subtract(const Duration(days: 2, hours: 10)),
      ),
    ];
  }
}
