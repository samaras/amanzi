import 'package:flutter/material.dart';

class WeatherAlertCard extends StatelessWidget {
  final bool floodWarning;
  final int daysSinceRain;
  final String nextForecast;
  final List<String> floodAreas;

  const WeatherAlertCard({
    required this.floodWarning,
    required this.daysSinceRain,
    required this.nextForecast,
    required this.floodAreas,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.warning,
                  color: floodWarning ? Colors.red : Colors.green,
                ),
                const SizedBox(width: 8),
                Text(
                  floodWarning ? 'Flood Warning Active' : 'No Flood Warning',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text('Days since last significant rain: $daysSinceRain'),
            Text('Next forecast: $nextForecast'),
            const SizedBox(height: 12),
            Text('Areas prone to flooding:'),
            ...floodAreas.map(
              (a) => Row(
                children: [
                  const Icon(Icons.location_on, size: 16),
                  const SizedBox(width: 4),
                  Text(a),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
