import 'package:flutter/material.dart';

import 'river_model.dart';

class RiverDetailScreen extends StatelessWidget {
  final River river;
  const RiverDetailScreen({required this.river, super.key});

  Color _colorForStatus(HealthStatus status) {
    switch (status) {
      case HealthStatus.critical:
        return Colors.red;
      case HealthStatus.poor:
        return Colors.orange;
      case HealthStatus.fair:
        return Colors.yellow;
      case HealthStatus.good:
        return Colors.green;
      case HealthStatus.excellent:
        return Colors.greenAccent;
    }
  }

  String _statusText(HealthStatus status) =>
      status.toString().split('.').last.toUpperCase();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(river.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              river.name,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text('Length: ${river.lengthKm.toStringAsFixed(0)} km'),
            Text('Provinces: ${river.provinces.join(', ')}'),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      color: _colorForStatus(river.healthStatus),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Health status: ${_statusText(river.healthStatus)}\n${river.description}',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            _flowGauge(),
            const SizedBox(height: 16),
            Text('Pollution index: ${river.pollutionIndex}/100'),
            LinearProgressIndicator(
              value: river.pollutionIndex / 100,
              color: Colors.redAccent,
              backgroundColor: Colors.white12,
            ),
            const SizedBox(height: 16),
            Text('Major dams: ${river.majorDams.join(', ')}'),
            const SizedBox(height: 8),
            Text('Tributaries: ${river.tributaries.join(', ')}'),
            const SizedBox(height: 16),
            Text(
              'Conservation tips:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Text('''- Reduce pollution runoff
- Support local clean-up efforts
- Report illegal dumping'''),
          ],
        ),
      ),
    );
  }

  Widget _flowGauge() {
    return CustomPaint(
      size: const Size(double.infinity, 100),
      painter: _GaugePainter(river.flowRateM3s),
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double value;
  _GaugePainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;
    final paintBg = Paint()
      ..color = Colors.white12
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;
    final paintVal = Paint()
      ..color = Colors.tealAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.1415,
      3.1415,
      false,
      paintBg,
    );
    final sweep = (value / 500) * 3.1415; // assume 500 m3/s max
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.1415,
      sweep,
      false,
      paintVal,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
