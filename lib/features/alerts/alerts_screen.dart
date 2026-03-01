import 'package:flutter/material.dart';
import '../../shared/widgets/shared_appbar.dart';
import '../../app/app_drawer.dart';

import 'alert_model.dart';
import 'alert_repository.dart';
import 'alert_banner_widget.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

enum AlertFilter { all, flood, restrictions, quality, maintenance }

class _AlertsScreenState extends State<AlertsScreen> {
  List<WaterAlert> _alerts = [];
  AlertFilter _filter = AlertFilter.all;
  final Set<String> _expanded = {};

  @override
  void initState() {
    super.initState();
    _alerts = AlertRepository.loadAlerts();
  }

  List<WaterAlert> get _filteredAlerts {
    if (_filter == AlertFilter.all) return _alerts;
    return _alerts.where((a) {
      switch (_filter) {
        case AlertFilter.flood:
          return a.type == AlertType.floodWarning;
        case AlertFilter.restrictions:
          return a.type == AlertType.restrictionChange;
        case AlertFilter.quality:
          return a.type == AlertType.qualityAdvisory;
        case AlertFilter.maintenance:
          return a.type == AlertType.maintenanceNotice;
        default:
          return true;
      }
    }).toList();
  }

  WaterAlert? get _criticalAlert {
    try {
      return _alerts.firstWhere(
        (a) => a.severity == AlertSeverity.critical && !a.isRead,
      );
    } catch (_) {
      return null;
    }
  }

  int get _unreadCount => _alerts.where((a) => !a.isRead).length;

  void _markRead(String id) {
    setState(() {
      final idx = _alerts.indexWhere((a) => a.id == id);
      if (idx != -1) _alerts[idx].isRead = true;
    });
  }

  void _remove(String id) {
    setState(() {
      _alerts.removeWhere((a) => a.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final list = _filteredAlerts;
    return Scaffold(
      appBar: const SharedAppBar(title: 'Alerts'),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          if (_criticalAlert != null) AlertBanner(alert: _criticalAlert!),
          _buildFilterRow(),
          if (_unreadCount > 0)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text(
                'Unread: $_unreadCount',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          Expanded(child: list.isEmpty ? _buildEmptyState() : _buildList(list)),
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: AlertFilter.values.map((f) {
          final label = _filterLabel(f);
          final selected = f == _filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(label),
              selected: selected,
              onSelected: (_) {
                setState(() {
                  _filter = f;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  String _filterLabel(AlertFilter f) {
    switch (f) {
      case AlertFilter.all:
        return 'All';
      case AlertFilter.flood:
        return 'Flood';
      case AlertFilter.restrictions:
        return 'Restrictions';
      case AlertFilter.quality:
        return 'Quality';
      case AlertFilter.maintenance:
        return 'Maintenance';
    }
  }

  Widget _buildList(List<WaterAlert> alerts) {
    return ListView.builder(
      itemCount: alerts.length,
      itemBuilder: (context, idx) {
        final alert = alerts[idx];
        return Dismissible(
          key: ValueKey(alert.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            _markRead(alert.id);
            _remove(alert.id);
          },
          background: Container(
            color: Colors.green,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 16),
            child: const Icon(Icons.done, color: Colors.white),
          ),
          child: _AlertCard(
            alert: alert,
            expanded: _expanded.contains(alert.id),
            onTap: () {
              setState(() {
                if (_expanded.contains(alert.id)) {
                  _expanded.remove(alert.id);
                } else {
                  _expanded.add(alert.id);
                }
              });
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.water, size: 80, color: Colors.blueAccent),
          SizedBox(height: 16),
          Text(
            "You're all caught up 💧",
            style: TextStyle(fontSize: 18, color: Colors.blueAccent),
          ),
        ],
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final WaterAlert alert;
  final bool expanded;
  final VoidCallback onTap;

  const _AlertCard({
    required this.alert,
    required this.expanded,
    required this.onTap,
  });

  Color _severityColor() {
    switch (alert.severity) {
      case AlertSeverity.low:
        return Colors.green;
      case AlertSeverity.medium:
        return Colors.orange;
      case AlertSeverity.high:
        return Colors.redAccent;
      case AlertSeverity.critical:
        return Colors.red;
    }
  }

  IconData _typeIcon() {
    switch (alert.type) {
      case AlertType.floodWarning:
        return Icons.water_drop;
      case AlertType.restrictionChange:
        return Icons.warning;
      case AlertType.lowDamLevel:
        return Icons.opacity;
      case AlertType.maintenanceNotice:
        return Icons.build;
      case AlertType.qualityAdvisory:
        return Icons.health_and_safety;
      case AlertType.rainfallAlert:
        return Icons.cloud;
    }
  }

  String _timeAgo() {
    final diff = DateTime.now().difference(alert.timestamp);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(width: 4, height: 40, color: _severityColor()),
                  const SizedBox(width: 8),
                  Icon(_typeIcon(), color: _severityColor()),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      alert.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Text(
                    _timeAgo(),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(expanded ? alert.body : _snippet(alert.body)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                children: alert.affectedAreas
                    .map(
                      (a) => Chip(
                        label: Text(a),
                        visualDensity: VisualDensity.compact,
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _snippet(String text, {int len = 60}) {
    if (text.length <= len) return text;
    return '${text.substring(0, len)}...';
  }
}
