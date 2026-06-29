import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/datasources/local/mock_data.dart';
import '../../providers/auth_provider.dart';
import '../../providers/issues_provider.dart';
import '../../widgets/glass_card.dart';

class RewardsScreen extends ConsumerWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider) ?? MockData.currentUser;
    final achievements = ref.watch(achievementsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Rewards & Gamification')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GlassCard(
              child: Row(
                children: [
                  _XpStat(label: 'XP', value: '${user.xp}', color: AppColors.primary),
                  _XpStat(label: 'Coins', value: '${user.coins}', color: AppColors.warning),
                  _XpStat(label: 'Streak', value: '${user.streakDays}d', color: AppColors.danger),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Weekly Challenge', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(MockData.weeklyChallenge),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: 0.33, color: AppColors.secondary),
                  const SizedBox(height: 4),
                  const Text('1/3 complete', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('Badges & Achievements', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...achievements.map(
              (a) => GlassCard(
                margin: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Text(a.icon, style: const TextStyle(fontSize: 32)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.title, style: Theme.of(context).textTheme.titleMedium),
                          Text(a.description, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                          if (!a.unlocked) ...[
                            const SizedBox(height: 6),
                            LinearProgressIndicator(value: a.progress, color: AppColors.accent),
                          ],
                        ],
                      ),
                    ),
                    Icon(
                      a.unlocked ? Icons.check_circle : Icons.lock_outline,
                      color: a.unlocked ? AppColors.primary : AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _XpStat extends StatelessWidget {
  const _XpStat({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
