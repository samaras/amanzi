import 'package:flutter/material.dart';

import 'alert_model.dart';

class AlertBanner extends StatefulWidget {
  final WaterAlert alert;

  const AlertBanner({required this.alert, super.key});

  @override
  State<AlertBanner> createState() => _AlertBannerState();
}

class _AlertBannerState extends State<AlertBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
      lowerBound: 0.8,
      upperBound: 1.0,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final severity = widget.alert.severity;
    final isCritical = severity == AlertSeverity.critical;
    final color = isCritical ? Colors.red : Colors.orange;

    Widget content = Container(
      color: color,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          Icon(Icons.warning, color: Colors.white),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              widget.alert.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );

    if (isCritical) {
      return ScaleTransition(scale: _controller, child: content);
    }
    return content;
  }
}
