import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/issues_provider.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  bool _heatmapEnabled = false;

  @override
  Widget build(BuildContext context) {
    final issues = ref.watch(issuesProvider).valueOrNull ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Issue Map'),
        actions: [
          IconButton(
            icon: Icon(_heatmapEnabled ? Icons.layers : Icons.layers_outlined),
            onPressed: () => setState(() => _heatmapEnabled = !_heatmapEnabled),
            tooltip: 'Toggle heatmap',
          ),
          IconButton(icon: const Icon(Icons.my_location), onPressed: () {}),
        ],
      ),
      body: Stack(
        children: [
          // Google Maps placeholder - configure API key in AndroidManifest
          Container(
            color: AppColors.background,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 64, color: AppColors.primary.withValues(alpha: 0.5)),
                  const SizedBox(height: 16),
                  const Text('Google Maps View'),
                  Text(
                    'Add GOOGLE_MAPS_API_KEY to run live map',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                  ),
                  if (_heatmapEnabled)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Chip(
                        label: const Text('Heatmap overlay enabled'),
                        backgroundColor: AppColors.warning.withValues(alpha: 0.2),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            left: 16,
            right: 16,
            child: SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: issues.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final issue = issues[i];
                  return GestureDetector(
                    onTap: () => context.push('/issue/${issue.id}'),
                    child: Container(
                      width: 160,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: issue.category.markerColor, width: 2),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: issue.category.markerColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  issue.category.label,
                                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            issue.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
