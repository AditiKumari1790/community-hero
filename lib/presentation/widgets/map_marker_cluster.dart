import 'package:flutter/material.dart';
import '../../core/constants/enums.dart';

/// Map marker cluster widget stub.
/// Integrate with google_maps_flutter cluster manager in production.
class MapMarkerCluster extends StatelessWidget {
  const MapMarkerCluster({
    super.key,
    required this.count,
    required this.category,
    this.onTap,
  });

  final int count;
  final IssueCategory category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: category.markerColor,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 6),
          ],
        ),
        child: Center(
          child: Text(
            '$count',
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
