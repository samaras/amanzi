import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import 'dashboard_provider.dart';
import '../../app/theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, provider, child) {
        final dateString = DateFormat.yMMMMd().format(provider.today);
        return RefreshIndicator(
          onRefresh: () async {
            provider.refresh();
            await Future.delayed(const Duration(milliseconds: 500));
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // greeting header
                Text(
                  provider.greeting,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(dateString, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 4),
                Text(
                  'Last updated: ${DateFormat.Hms().format(provider.today)}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(fontSize: 12),
                ),
                const SizedBox(height: 16),

                // national water status hero card
                _NationalStatusCard(provider: provider),
                const SizedBox(height: 16),

                // quick stats horizontal
                SizedBox(
                  height: 140,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: provider.quickStats.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final stat = provider.quickStats[index];
                      return _QuickStatCard(stat: stat);
                    },
                  ),
                ),
                const SizedBox(height: 24),

                // usage banner
                _UsageBanner(usage: provider.usageLitres),
                const SizedBox(height: 24),

                // latest alerts
                Text(
                  'Latest Alerts',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Column(
                  children: provider.latestAlerts
                      .map((a) => _AlertTile(alert: a))
                      .toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NationalStatusCard extends StatelessWidget {
  final DashboardProvider provider;
  const _NationalStatusCard({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'National Water Status',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: provider.statusColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                provider.overallStatus,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _MiniStat(
                  label: 'Avg Dam Level',
                  value: '${provider.avgDamLevel.toStringAsFixed(1)}%',
                ),
                _MiniStat(
                  label: 'Restrictions',
                  value: provider.restrictionsActive.toString(),
                ),
                _MiniStat(
                  label: 'Rainy Days',
                  value: provider.rainyDaysThisMonth.toString(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  const _MiniStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Colors.white.withValues(alpha: 0.7)),
        ),
      ],
    );
  }
}

class _QuickStatCard extends StatelessWidget {
  final QuickStat stat;
  const _QuickStatCard({required this.stat});

  Color _colorForPercent(double p) {
    if (p > 0.6) return Colors.green;
    if (p > 0.4) return Colors.amber;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    final percent = stat.percent;
    final color = _colorForPercent(percent);
    return SizedBox(
      width: 120,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularPercentIndicator(
                radius: 40,
                lineWidth: 6,
                percent: percent,
                progressColor: color,
                backgroundColor: Colors.white12,
                center: Text('${(percent * 100).toStringAsFixed(0)}%'),
              ),
              const SizedBox(height: 8),
              Text(
                stat.label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UsageBanner extends StatefulWidget {
  final double usage;
  const _UsageBanner({required this.usage});

  @override
  State<_UsageBanner> createState() => _UsageBannerState();
}

class _UsageBannerState extends State<_UsageBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _WaveClipper(_controller),
      child: Container(
        height: 120,
        color: AppTheme.accentColor.withValues(alpha: 0.3),
        alignment: Alignment.center,
        child: Text(
          'Your Usage Today: ${widget.usage.toStringAsFixed(0)} L',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}

class _WaveClipper extends CustomClipper<Path> {
  final Animation<double> animation;
  _WaveClipper(this.animation) : super(reclip: animation);

  @override
  Path getClip(Size size) {
    final path = Path();
    final waveHeight = 10.0;
    final speed = animation.value * 2 * 3.1415;
    path.lineTo(0, size.height - waveHeight);
    for (double x = 0; x <= size.width; x++) {
      double y =
          size.height -
          waveHeight *
              (1 + (math.sin((x / size.width * 2 * 3.1415) + speed))) /
              2;
      path.lineTo(x, y);
    }
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}

class _AlertTile extends StatelessWidget {
  final AlertItem alert;
  const _AlertTile({required this.alert});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        title: Text(alert.title),
        subtitle: Text(alert.description),
        trailing: Text(DateFormat.Hm().format(alert.time)),
      ),
    );
  }
}
