import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import 'dam_model.dart';

class DamDetailScreen extends StatefulWidget {
  final Dam dam;
  const DamDetailScreen({required this.dam, super.key});

  @override
  State<DamDetailScreen> createState() => _DamDetailScreenState();
}

class _DamDetailScreenState extends State<DamDetailScreen> {
  bool _oneYear = true;

  List<FlSpot> _spots() {
    final entries = widget.dam.historicalLevels.entries.toList();
    entries.sort((a, b) => a.key.compareTo(b.key));
    if (!_oneYear && entries.length > 10) {
      // simulate 10-year by repeating pattern
    }
    List<FlSpot> spots = [];
    for (int i = 0; i < entries.length; i++) {
      spots.add(FlSpot(i.toDouble(), entries[i].value * 100));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final dam = widget.dam;
    return Scaffold(
      appBar: AppBar(title: Text(dam.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Container(height: 180, color: Colors.blueGrey),
                Positioned(
                  bottom: 8,
                  left: 16,
                  child: Text(
                    dam.name,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineMedium?.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _statTile(
                        'Capacity',
                        '${dam.capacityMcm.toStringAsFixed(0)} Mcm',
                      ),
                      _statTile(
                        'Volume',
                        '${dam.currentVolumeMcm.toStringAsFixed(0)} Mcm',
                      ),
                      _statTile('Built', dam.builtYear.toString()),
                      _statTile(
                        'Catchment',
                        '${dam.catchmentAreaKm2.toStringAsFixed(0)} km²',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Text(
                        'Historical Levels',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _oneYear = !_oneYear;
                          });
                        },
                        child: Text(_oneYear ? '10Y' : '1Y'),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 200,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: _spots(),
                            isCurved: true,
                            barWidth: 2,
                            gradient: const LinearGradient(
                              colors: [Colors.tealAccent],
                            ),
                            dotData: FlDotData(show: false),
                          ),
                        ],
                        titlesData: FlTitlesData(show: false),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _infoRow('Primary river', dam.primaryRiver),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // placeholder map action
                    },
                    child: const Text('View on Map'),
                  ),
                  const SizedBox(height: 24),
                  _rainfallSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statTile(String label, String value) {
    return SizedBox(
      width: 100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        Text('$label: ', style: Theme.of(context).textTheme.bodyMedium),
        Expanded(child: Text(value)),
      ],
    );
  }

  Widget _rainfallSection() {
    // generate mock value
    final double rain = (100 + widget.dam.capacityMcm * 0.01);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rainfall last 30 days',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text('${rain.toStringAsFixed(0)} Mcm'),
      ],
    );
  }
}
