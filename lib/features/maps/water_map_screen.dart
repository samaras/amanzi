import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../shared/widgets/shared_appbar.dart';
import '../../app/app_drawer.dart';
import '../dams/dam_repository.dart';
import '../dams/dam_model.dart';
import '../dams/dam_detail_screen.dart';

class WaterMapScreen extends StatefulWidget {
  const WaterMapScreen({super.key});

  @override
  State<WaterMapScreen> createState() => _WaterMapScreenState();
}

class River {
  final String name;
  final List<LatLng> points;
  final Color color;
  River(this.name, this.points, this.color);
}

class _WaterMapScreenState extends State<WaterMapScreen> {
  final MapController _mapController = MapController();
  bool _showDams = true;
  bool _showRivers = true;
  bool _showCatchments = true;
  bool _showFloodRisk = true;
  bool _showReservoirs = true;
  bool _infoMode = false;

  String _selectedProvince = 'All';

  final LatLng _initialCenter = LatLng(-26.2041, 28.0473);
  final double _initialZoom = 6;

  List<Marker> _damMarkers = [];
  List<Marker> _infoMarkers = [];
  List<River> _rivers = [];
  List<Polyline> _riverLines = [];
  List<Marker> _riverLabelMarkers = [];
  List<Polygon> _catchmentPolygons = [];
  List<Marker> _floodMarkers = [];
  List<Marker> _reservoirMarkers = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    // dams
    final dams = DamRepository.loadDams();
    _damMarkers = dams.map((d) {
      Color color;
      if (d.currentLevelPercent > 0.8) {
        color = Colors.green;
      } else if (d.currentLevelPercent > 0.6) {
        color = Colors.yellow;
      } else if (d.currentLevelPercent > 0.4) {
        color = Colors.orange;
      } else {
        color = Colors.red;
      }
      return Marker(
        width: 40,
        height: 40,
        point: LatLng(d.latitude, d.longitude),
        builder: (ctx) => GestureDetector(
          onTap: () => _onDamTap(d),
          child: Icon(Icons.location_on, color: color, size: 40),
        ),
      );
    }).toList();
    _infoMarkers = dams
        .map(
          (d) => Marker(
            point: LatLng(d.latitude, d.longitude),
            builder: (ctx) => Text(
              d.name,
              style: const TextStyle(
                color: Colors.white,
                backgroundColor: Colors.black45,
                fontSize: 12,
              ),
            ),
          ),
        )
        .toList();

    // rivers (mock coordinates)
    _rivers = [
      River('Vaal River', [
        LatLng(-27.0, 26.5),
        LatLng(-26.0, 27.5),
        LatLng(-25.0, 28.0),
      ], Colors.green),
      River('Orange River', [
        LatLng(-31.0, 22.0),
        LatLng(-30.0, 24.0),
        LatLng(-29.0, 26.0),
      ], Colors.orange),
    ];
    _riverLines = _rivers
        .map(
          (r) => Polyline(points: r.points, color: r.color, strokeWidth: 4.0),
        )
        .toList();
    // also create a small clickable marker at midpoint of each river
    _riverLabelMarkers = _rivers.map((r) {
      final mid = r.points[r.points.length ~/ 2];
      return Marker(
        point: mid,
        width: 24,
        height: 24,
        builder: (ctx) => GestureDetector(
          onTap: () => _showRiverName(r.name),
          child: Icon(Icons.water_drop, color: r.color, size: 24),
        ),
      );
    }).toList();

    // catchments (approximate rectangles)
    _catchmentPolygons = [
      Polygon(
        points: [
          LatLng(-29.0, 26.0),
          LatLng(-29.0, 30.0),
          LatLng(-26.0, 30.0),
          LatLng(-26.0, 26.0),
        ],
        color: Colors.teal.withValues(alpha: 0.3),
        borderColor: Colors.teal,
        borderStrokeWidth: 2,
      ),
      Polygon(
        points: [
          LatLng(-31.0, 22.0),
          LatLng(-31.0, 29.0),
          LatLng(-29.0, 29.0),
          LatLng(-29.0, 22.0),
        ],
        color: Colors.amber.withValues(alpha: 0.3),
        borderColor: Colors.amber,
        borderStrokeWidth: 2,
      ),
    ];

    // flood-prone markers (mock coordinates in Gauteng)
    _floodMarkers = [
      Marker(
        point: LatLng(-26.0, 28.1),
        builder: (_) => const Icon(Icons.warning, color: Colors.red),
      ),
      Marker(
        point: LatLng(-26.0, 28.0),
        builder: (_) => const Icon(Icons.warning, color: Colors.red),
      ),
      Marker(
        point: LatLng(-26.2, 28.0),
        builder: (_) => const Icon(Icons.warning, color: Colors.red),
      ),
    ];

    // reservoirs
    _reservoirMarkers = [
      Marker(
        point: LatLng(-26.3, 28.0),
        width: 20,
        height: 20,
        builder: (_) => const Icon(Icons.circle, color: Colors.blue, size: 20),
      ),
    ];
  }

  void _onDamTap(Dam dam) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(dam.name, style: Theme.of(context).textTheme.headlineSmall),
            Text(
              'Level: ${(dam.currentLevelPercent * 100).toStringAsFixed(1)}%',
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DamDetailScreen(dam: dam)),
                );
              },
              child: const Text('View details'),
            ),
          ],
        ),
      ),
    );
  }

  void _zoomToLocation() {
    _mapController.move(_initialCenter, 10);
  }

  void _showRiverName(String name) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(name)));
  }

  void _jumpProvince(String province) {
    final Map<String, LatLng> centers = {
      'Gauteng': LatLng(-26.2, 28.0),
      'Western Cape': LatLng(-34.0, 18.5),
      'KwaZulu-Natal': LatLng(-29.0, 30.9),
    };
    final pt = centers[province];
    if (pt != null) {
      _mapController.move(pt, 8);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SharedAppBar(title: 'Map'),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                DropdownButton<String>(
                  value: _selectedProvince,
                  underline: const SizedBox(),
                  items: [
                    'All',
                    'Gauteng',
                    'Western Cape',
                    'KwaZulu-Natal',
                  ].map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                  onChanged: (v) {
                    if (v != null) {
                      setState(() {
                        _selectedProvince = v;
                      });
                      if (v != 'All') _jumpProvince(v);
                    }
                  },
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(_infoMode ? Icons.info : Icons.map),
                  onPressed: () {
                    setState(() {
                      _infoMode = !_infoMode;
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                center: _initialCenter,
                zoom: _initialZoom,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: const ['a', 'b', 'c'],
                ),
                if (_showCatchments) PolygonLayer(polygons: _catchmentPolygons),
                if (_showRivers) ...[
                  PolylineLayer(polylines: _riverLines),
                  MarkerLayer(markers: _riverLabelMarkers),
                ],
                if (_showDams) MarkerLayer(markers: _damMarkers),
                if (_infoMode) MarkerLayer(markers: _infoMarkers),
                if (_showFloodRisk) MarkerLayer(markers: _floodMarkers),
                if (_showReservoirs) MarkerLayer(markers: _reservoirMarkers),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'layers',
            onPressed: _showLayerSheet,
            child: const Icon(Icons.layers),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'location',
            onPressed: _zoomToLocation,
            child: const Icon(Icons.my_location),
          ),
        ],
      ),
    );
  }

  void _showLayerSheet() {
    showModalBottomSheet(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _layerToggle('Dams', _showDams, (v) {
                  setModalState(() => _showDams = v);
                  setState(() {});
                }),
                _layerToggle('Rivers', _showRivers, (v) {
                  setModalState(() => _showRivers = v);
                  setState(() {});
                }),
                _layerToggle('Catchments', _showCatchments, (v) {
                  setModalState(() => _showCatchments = v);
                  setState(() {});
                }),
                _layerToggle('Flood risk', _showFloodRisk, (v) {
                  setModalState(() => _showFloodRisk = v);
                  setState(() {});
                }),
                _layerToggle('Reservoirs', _showReservoirs, (v) {
                  setModalState(() => _showReservoirs = v);
                  setState(() {});
                }),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _layerToggle(String label, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(label),
      value: value,
      onChanged: onChanged,
    );
  }
}
