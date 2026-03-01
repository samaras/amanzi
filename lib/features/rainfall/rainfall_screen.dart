import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../shared/widgets/shared_appbar.dart';
import '../../app/app_drawer.dart';
import 'rainfall_model.dart';
import 'rainfall_repository.dart';
import 'weather_alert_card.dart';

class RainfallScreen extends StatefulWidget {
  const RainfallScreen({super.key});

  @override
  State<RainfallScreen> createState() => _RainfallScreenState();
}

class _RainfallScreenState extends State<RainfallScreen> {
  final regions = ['Gauteng', 'Western Cape', 'KZN', 'Free State', 'Limpopo'];
  String selected = 'Gauteng';
  bool showTenYear = false;

  List<RainfallData> get currentData =>
      RainfallRepository.loadData().where((d) => d.region == selected).toList();

  List<RainfallData> get tenYearData =>
      RainfallRepository.tenYearAverages(selected);

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final monthData = currentData.firstWhere((d) => d.month == now.month);
    final avg1y = monthData.historicalAverageMm;
    final avg10 = tenYearData
        .firstWhere((d) => d.month == now.month)
        .rainfallMm;
    return Scaffold(
      appBar: const SharedAppBar(title: 'Rainfall'),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              children: regions.map((r) {
                final sel = r == selected;
                return ChoiceChip(
                  label: Text(r),
                  selected: sel,
                  onSelected: (_) {
                    setState(() => selected = r);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            _monthCard(
              currentMm: monthData.rainfallMm,
              avg1y: avg1y,
              avg10: avg10,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Compare to 10-year average'),
                Switch(
                  value: showTenYear,
                  onChanged: (v) => setState(() => showTenYear = v),
                ),
              ],
            ),
            SizedBox(height: 200, child: _buildChart()),
            const SizedBox(height: 16),
            _seasonalSummary(),
            const SizedBox(height: 16),
            _floodRiskSection(),
            const SizedBox(height: 16),
            WeatherAlertCard(
              floodWarning: selected == 'Western Cape',
              daysSinceRain: 3,
              nextForecast: 'Tomorrow 20mm',
              floodAreas: ['Riverbanks', 'Low-lying suburbs'],
            ),
          ],
        ),
      ),
    );
  }

  Widget _monthCard({
    required double currentMm,
    required double avg1y,
    required double avg10,
  }) {
    final percent = currentMm / (showTenYear ? avg10 : avg1y);
    final arrow = percent >= 1 ? Icons.arrow_upward : Icons.arrow_downward;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'This Month vs Historical',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('Current: ${currentMm.toStringAsFixed(1)} mm'),
            Text('1Y avg: ${avg1y.toStringAsFixed(1)} mm'),
            Text('10Y avg: ${avg10.toStringAsFixed(1)} mm'),
            Row(
              children: [
                Icon(arrow),
                Text('${(percent * 100).toStringAsFixed(0)}%'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart() {
    final data = showTenYear ? tenYearData : currentData;
    final avgLine = tenYearData;
    return BarChart(
      BarChartData(
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(show: false),
        barGroups: data
            .map(
              (d) => BarChartGroupData(
                x: d.month,
                barRods: [
                  BarChartRodData(toY: d.rainfallMm, color: Colors.teal),
                ],
              ),
            )
            .toList(),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            HorizontalLine(
              y: avgLine.map((d) => d.rainfallMm).reduce((a, b) => a + b) / 12,
              color: Colors.amber,
            ),
          ],
        ),
      ),
    );
  }

  Widget _seasonalSummary() {
    return Text(
      '$selected typically receives 60% of annual rainfall Oct–Mar',
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }

  Widget _floodRiskSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          'Flood risk areas in $selected: Riverbanks, informal settlements',
        ),
      ),
    );
  }
}
