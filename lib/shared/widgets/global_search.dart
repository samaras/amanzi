import 'package:flutter/material.dart';

import '../../features/dams/dam_repository.dart';
import '../../features/rivers/river_repository.dart';
import '../../features/restrictions/restriction_repository.dart';
import '../../features/dams/dam_model.dart';
import '../../features/rivers/river_model.dart';
import '../../features/restrictions/restriction_model.dart';
import '../../features/dams/dam_detail_screen.dart';
import '../../features/rivers/river_list_screen.dart';
import '../../features/restrictions/restrictions_screen.dart';

class GlobalSearch extends SearchDelegate<String> {
  final List<Dam> _dams = DamRepository.loadDams();
  final List<River> _rivers = RiverRepository.loadRivers();
  final List<WaterRestriction> _areas =
      RestrictionRepository.loadRestrictions();

  GlobalSearch() : super(searchFieldLabel: 'Search all');

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ''),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final damMatches = _dams
        .where((d) => d.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    final riverMatches = _rivers
        .where((r) => r.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    final areaMatches = _areas
        .where(
          (a) => a.municipality.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    if (damMatches.isEmpty && riverMatches.isEmpty && areaMatches.isEmpty) {
      return const Center(child: Text('No results found'));
    }

    return ListView(
      children: [
        if (damMatches.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Dams', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          ...damMatches.map(
            (d) => ListTile(
              leading: const Icon(Icons.water),
              title: Text(d.name),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DamDetailScreen(dam: d)),
                );
              },
            ),
          ),
        ],
        if (riverMatches.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Rivers',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ...riverMatches.map(
            (r) => ListTile(
              leading: const Icon(Icons.water),
              title: Text(r.name),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RiverListScreen()),
                );
              },
            ),
          ),
        ],
        if (areaMatches.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Municipalities',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ...areaMatches.map(
            (a) => ListTile(
              leading: const Icon(Icons.location_city),
              title: Text(a.municipality),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RestrictionsScreen()),
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return buildResults(context);
  }
}
