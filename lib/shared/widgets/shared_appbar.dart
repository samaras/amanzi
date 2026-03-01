import 'package:flutter/material.dart';
import '../../features/alerts/alert_repository.dart';
import '../../features/alerts/alert_model.dart';
import 'global_search.dart';

class SharedAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const SharedAppBar({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    final unreadCritical = AlertRepository.loadAlerts().any(
      (a) => a.severity == AlertSeverity.critical && !a.isRead,
    );
    return AppBar(
      leading: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: const Icon(Icons.water_drop, color: Colors.cyanAccent),
      ),
      title: Text(title),
      actions: [
        if (unreadCritical)
          Padding(
            padding: const EdgeInsets.only(right: 8.0, top: 12.0),
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
        IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {
            showSearch(context: context, delegate: GlobalSearch());
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
