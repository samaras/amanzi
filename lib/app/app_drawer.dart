import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.blueGrey),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'AquaSA',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
                SizedBox(height: 4),
                Text('v1.0.0', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.grain),
            title: const Text('Rainfall'),
            onTap: () {
              context.go('/rainfall');
            },
          ),
          ListTile(
            leading: const Icon(Icons.map),
            title: const Text('Maps'),
            onTap: () {
              context.go('/map');
            },
          ),
          ListTile(
            leading: const Icon(Icons.warning),
            title: const Text('Restrictions'),
            onTap: () {
              context.go('/restrictions');
            },
          ),
          ListTile(
            leading: const Icon(Icons.self_improvement),
            title: const Text('Self-Sufficiency Hub'),
            onTap: () {
              context.go('/self_sufficiency');
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('About', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'AquaSA helps you track water resources, alerts and usage.\nDeveloped as a demo app.',
            ),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Data Sources',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const ListTile(title: Text('DWS (Dept of Water & Sanitation)')),
          const ListTile(title: Text('SA Weather Service')),
          const ListTile(title: Text('Rand Water')),
          const ListTile(title: Text('Stats SA')),
        ],
      ),
    );
  }
}
