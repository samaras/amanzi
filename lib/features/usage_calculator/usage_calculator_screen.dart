import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../shared/widgets/shared_appbar.dart';
import '../../app/app_drawer.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

import 'usage_model.dart';
import 'usage_provider.dart';

class UsageCalculatorScreen extends StatelessWidget {
  const UsageCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UsageProvider(),
      child: const _UsageContent(),
    );
  }
}

class _UsageContent extends StatelessWidget {
  const _UsageContent();

  @override
  Widget build(BuildContext context) {
    return Consumer<UsageProvider>(
      builder: (context, provider, child) {
        final total = provider.totalLitres;
        return Scaffold(
          appBar: const SharedAppBar(title: 'Usage Calculator'),
          drawer: const AppDrawer(),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _animatedTotal(total),
                const SizedBox(height: 16),
                _activitiesGrid(provider),
                const SizedBox(height: 16),
                _summaryCard(total),
                const SizedBox(height: 16),
                if (total > 200) _tipsPanel(provider),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    provider.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Saved usage')),
                    );
                  },
                  child: const Text('Save Today'),
                ),
                const SizedBox(height: 16),
                _historySection(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _animatedTotal(double total) {
    return Center(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: total),
        duration: const Duration(seconds: 1),
        builder: (context, value, child) {
          return Text(
            'My Daily Usage: ${value.toStringAsFixed(0)} L',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          );
        },
      ),
    );
  }

  Widget _activitiesGrid(UsageProvider provider) {
    final activities = WaterActivity.values;
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 3,
      children: activities.map((a) => _activityCard(a, provider)).toList(),
    );
  }

  Widget _activityCard(WaterActivity a, UsageProvider provider) {
    double count = provider.getCount(a);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Icon(a.icon),
            const SizedBox(width: 8),
            Expanded(child: Text(a.name)),
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: () {
                provider.decrement(a);
                HapticFeedback.selectionClick();
              },
            ),
            Text(count.toStringAsFixed(0)),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                provider.increment(a);
                HapticFeedback.selectionClick();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard(double total) {
    final avg = 237;
    final rec = 50;
    final cost = total / 1000 * 12; // R12 per kilolitre
    final monthly = cost * 30;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total litres today: ${total.toStringAsFixed(0)} L'),
            Text('SA average: $avg L'),
            Text('Recommended: $rec L'),
            Text('Estimated cost: R${cost.toStringAsFixed(2)}'),
            Text('Monthly bill est: R${monthly.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }

  Widget _tipsPanel(UsageProvider provider) {
    // simplistic tips by highest use
    double maxUse = 0;
    WaterActivity top = WaterActivity.drinkingGlass;
    for (var a in WaterActivity.values) {
      double litres = provider.getCount(a) * a.litresPerUse;
      if (a == WaterActivity.toiletFlush && provider.newCistern) {
        litres = provider.getCount(a) * 4.5;
      }
      if (litres > maxUse) {
        maxUse = litres;
        top = a;
      }
    }
    return Card(
      color: Colors.yellow[100],
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text('Tip: Consider reducing usage of ${top.name}'),
      ),
    );
  }

  Widget _historySection() {
    // dummy last 7 days values
    final data = List.generate(7, (i) => 100 + i * 20.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('History (last 7 days):'),
        SizedBox(
          height: 100,
          child: BarChart(
            BarChartData(
              gridData: FlGridData(show: false),
              titlesData: FlTitlesData(show: false),
              barGroups: data
                  .asMap()
                  .entries
                  .map(
                    (e) => BarChartGroupData(
                      x: e.key,
                      barRods: [
                        BarChartRodData(toY: e.value, color: Colors.teal),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
