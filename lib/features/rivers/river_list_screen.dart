import 'package:flutter/material.dart';
import '../../shared/widgets/shared_appbar.dart';
import '../../app/app_drawer.dart';

import 'river_model.dart';
import 'river_repository.dart';
import 'river_detail_screen.dart';

class RiverListScreen extends StatelessWidget {
  const RiverListScreen({super.key});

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

  String _statusText(HealthStatus status) {
    return status.toString().split('.').last.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final rivers = RiverRepository.loadRivers();
    return Scaffold(
      appBar: const SharedAppBar(title: 'Rivers'),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text('''River health ratings:
Red = Critical
Orange = Poor
Yellow = Fair
Green = Good/Excellent''', style: Theme.of(context).textTheme.bodyMedium),
            ),
          ),
          Expanded(
            child: rivers.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.water, size: 80, color: Colors.blueGrey),
                        SizedBox(height: 12),
                        Text(
                          'No rivers available',
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: rivers.length,
                    itemBuilder: (context, index) {
                      final r = rivers[index];
                      return ListTile(
                        title: Text(r.name),
                        subtitle: Text(
                          '${r.lengthKm.toStringAsFixed(0)} km · ${r.provinces.join(', ')}',
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _colorForStatus(r.healthStatus),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _statusText(r.healthStatus),
                            style: const TextStyle(color: Colors.black),
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RiverDetailScreen(river: r),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
