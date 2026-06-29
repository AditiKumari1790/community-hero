import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/issues_provider.dart';
import '../../widgets/glass_card.dart';

class LeaderboardScreen extends ConsumerWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(leaderboardProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Hero Leaderboard')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: entries.length,
        itemBuilder: (_, i) {
          final entry = entries[i];
          final medal = i == 0
              ? '🥇'
              : i == 1
                  ? '🥈'
                  : i == 2
                      ? '🥉'
                      : '#${entry.rank}';
          return GlassCard(
            margin: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Text(medal, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 16),
                CircleAvatar(
                  backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                  child: Text(entry.displayName[0]),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.displayName, style: Theme.of(context).textTheme.titleMedium),
                      Text('${entry.xp} XP', style: const TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                Icon(Icons.trending_up, color: AppColors.secondary),
              ],
            ),
          );
        },
      ),
    );
  }
}
