import 'package:flutter/material.dart';
import '../../shared/widgets/shared_appbar.dart';
import '../../app/app_drawer.dart';

import 'dam_model.dart';
import 'dam_repository.dart';
import 'dam_detail_screen.dart';

class DamListScreen extends StatefulWidget {
  const DamListScreen({super.key});

  @override
  State<DamListScreen> createState() => _DamListScreenState();
}

class _DamListScreenState extends State<DamListScreen> {
  final List<Dam> _allDams = DamRepository.loadDams();
  String _search = '';
  final Set<String> _selectedProvinces = {};
  final Set<String> _selectedLevels = {};

  List<Dam> get _filtered {
    return _allDams.where((d) {
      final matchName = d.name.toLowerCase().contains(_search.toLowerCase());
      final matchProvince =
          _selectedProvinces.isEmpty ||
          _selectedProvinces.any((p) => d.province.contains(p));
      final level = _levelLabel(d.currentLevelPercent);
      final matchLevel =
          _selectedLevels.isEmpty || _selectedLevels.contains(level);
      return matchName && matchProvince && matchLevel;
    }).toList();
  }

  static String _levelLabel(double percent) {
    if (percent < 0.4) return 'Critical';
    if (percent < 0.6) return 'Low';
    return 'Good';
  }

  @override
  Widget build(BuildContext context) {
    final provinces = _allDams.map((d) => d.province).toSet().toList();
    provinces.sort();
    return Scaffold(
      appBar: const SharedAppBar(title: 'Dams & Rivers'),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search dams',
              ),
              onChanged: (v) => setState(() {
                _search = v;
              }),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: provinces.map((p) {
                final selected = _selectedProvinces.contains(p);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(p),
                    selected: selected,
                    onSelected: (val) {
                      setState(() {
                        if (val) {
                          _selectedProvinces.add(p);
                        } else {
                          _selectedProvinces.remove(p);
                        }
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: ['Critical', 'Low', 'Good'].map((lvl) {
                final sel = _selectedLevels.contains(lvl);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(lvl),
                    selected: sel,
                    onSelected: (val) {
                      setState(() {
                        if (val) {
                          _selectedLevels.add(lvl);
                        } else {
                          _selectedLevels.remove(lvl);
                        }
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.water, size: 80, color: Colors.blueGrey),
                        SizedBox(height: 12),
                        Text('No dams found', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final dam = _filtered[index];
                      return DamCard(dam: dam);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class DamCard extends StatelessWidget {
  final Dam dam;
  const DamCard({required this.dam, super.key});

  Color _colorForPercent(double p) {
    if (p < 0.4) return Colors.red;
    if (p < 0.6) return Colors.amber;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorForPercent(dam.currentLevelPercent);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DamDetailScreen(dam: dam)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(dam.name, style: Theme.of(context).textTheme.titleMedium),
              Text(dam.province, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: dam.currentLevelPercent,
                color: color,
                backgroundColor: Colors.white12,
              ),
              const SizedBox(height: 4),
              Text(
                '${(dam.currentLevelPercent * 100).toStringAsFixed(1)}% of ${dam.capacityMcm.toStringAsFixed(0)} Mcm',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
