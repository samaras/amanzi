import 'package:flutter/material.dart';

class QuickStat {
  final String label;
  final double percent;

  QuickStat({required this.label, required this.percent});
}

class AlertItem {
  final String title;
  final String description;
  final DateTime time;

  AlertItem({
    required this.title,
    required this.description,
    required this.time,
  });
}

class DashboardProvider extends ChangeNotifier {
  // greeting/header
  String get greeting => 'Good morning, Joburg 💧';
  DateTime _today = DateTime.now();
  DateTime get today => _today;

  void refresh() {
    _today = DateTime.now();
    notifyListeners();
  }

  // national water status
  String overallStatus = 'MODERATE STRESS';
  Color statusColor = Colors.amber;
  double avgDamLevel = 52.3;
  int restrictionsActive = 3;
  int rainyDaysThisMonth = 5;

  // quick stats
  List<QuickStat> get quickStats => [
    QuickStat(label: 'Vaal Dam', percent: 0.542),
    QuickStat(label: 'Rand Water', percent: 0.61),
    QuickStat(label: 'Hartbeespoort', percent: 0.38),
  ];

  // usage
  double get usageLitres => 1_234.0;

  // alerts
  List<AlertItem> get latestAlerts => [
    AlertItem(
      title: 'Restriction Level Change',
      description: 'Restrictions moved to Level 3 for Johannesburg.',
      time: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    AlertItem(
      title: 'Flood Warning',
      description: 'Heavy rains expected in the northern suburbs.',
      time: DateTime.now().subtract(const Duration(days: 1)),
    ),
    AlertItem(
      title: 'Maintenance Notice',
      description: 'Scheduled maintenance at the Rand Water Plant.',
      time: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];
}
