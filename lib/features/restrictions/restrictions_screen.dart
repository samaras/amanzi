import 'package:flutter/material.dart';
import '../../shared/widgets/shared_appbar.dart';
import '../../app/app_drawer.dart';

import 'restriction_model.dart';
import 'restriction_repository.dart';

class RestrictionsScreen extends StatefulWidget {
  const RestrictionsScreen({super.key});

  @override
  State<RestrictionsScreen> createState() => _RestrictionsScreenState();
}

class _RestrictionsScreenState extends State<RestrictionsScreen> {
  List<WaterRestriction> _all = [];
  String _search = '';
  final Set<String> _provinces = {};

  @override
  void initState() {
    super.initState();
    _all = RestrictionRepository.loadRestrictions();
  }

  List<WaterRestriction> get _filtered {
    return _all.where((r) {
      final matchesSearch = r.municipality.toLowerCase().contains(
        _search.toLowerCase(),
      );
      final matchesProvince =
          _provinces.isEmpty || _provinces.contains(r.province);
      return matchesSearch && matchesProvince;
    }).toList();
  }

  Color _colorForLevel(RestrictionLevel lvl) {
    switch (lvl) {
      case RestrictionLevel.none:
        return Colors.blue;
      case RestrictionLevel.level1:
        return Colors.green;
      case RestrictionLevel.level2:
        return Colors.yellow;
      case RestrictionLevel.level3:
        return Colors.orange;
      case RestrictionLevel.level4:
        return Colors.red;
      case RestrictionLevel.level5:
        return Colors.red[900]!;
    }
  }

  String _levelText(RestrictionLevel lvl) =>
      lvl.toString().split('.').last.toUpperCase();

  @override
  Widget build(BuildContext context) {
    final provs = _all.map((r) => r.province).toSet().toList();
    provs.sort();
    // simulate user location
    final userLoc = _all.isNotEmpty ? _all.first : null;
    return Scaffold(
      appBar: const SharedAppBar(title: 'Water Restrictions'),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Find your municipality',
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: provs.map((p) {
                final sel = _provinces.contains(p);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(p),
                    selected: sel,
                    onSelected: (v) {
                      setState(() {
                        if (v) {
                          _provinces.add(p);
                        } else {
                          _provinces.remove(p);
                        }
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(height: 1),
          if (userLoc != null) _buildUserCard(userLoc),
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.no_drinks, size: 80, color: Colors.blueGrey),
                        SizedBox(height: 12),
                        Text(
                          'No restrictions match your search',
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, i) {
                      final r = _filtered[i];
                      return ListTile(
                        title: Text(r.municipality),
                        subtitle: Text(r.province),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _colorForLevel(r.currentLevel),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(_levelText(r.currentLevel)),
                        ),
                        onTap: () => _showDetail(r),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard(WaterRestriction r) {
    return Card(
      color: Colors.lightBlue[50],
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text('Your area: ${r.municipality}'),
        subtitle: Text('Level ${_levelText(r.currentLevel)}'),
        trailing: Icon(Icons.location_pin),
      ),
    );
  }

  void _showDetail(WaterRestriction r) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${r.municipality} - ${_levelText(r.currentLevel)}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('Water board: ${r.waterBoard}'),
              Text('Contact: ${r.contact}'),
              Text(
                'Effective: ${r.effectiveDate.toLocal().toString().split(' ')[0]}',
              ),
              Text(
                'Next review: ${r.nextReviewDate.toLocal().toString().split(' ')[0]}',
              ),
              const SizedBox(height: 8),
              Text('Rules:', style: Theme.of(context).textTheme.titleMedium),
              ...r.rules.map((rule) => Text('- $rule')),
              const SizedBox(height: 8),
              Text('Upcoming restrictions: TBD'),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Set Reminder'),
              ),
              const SizedBox(height: 8),
              Text('Tariffs: Joburg, Cape Town, Tshwane'),
            ],
          ),
        );
      },
    );
  }
}
