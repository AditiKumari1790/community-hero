import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/datasources/local/mock_data.dart';
import '../../providers/auth_provider.dart';
import '../../providers/issues_provider.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/issue_card.dart';
import '../../widgets/reputation_badge.dart';
import '../../widgets/skeleton_loader.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider) ?? MockData.currentUser;
    final issuesAsync = ref.watch(issuesProvider);
    final trending = ref.watch(issuesProvider.notifier).trending;
    final resolvedToday = ref.watch(issuesProvider.notifier).resolvedToday.length;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 120,
          floating: true,
          flexibleSpace: FlexibleSpaceBar(
            title: Text('Hello, ${user.displayName.split(' ').first}'),
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withValues(alpha: 0.15),
                    AppColors.secondary.withValues(alpha: 0.15),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () => context.push(AppRoutes.notifications),
            ),
            IconButton(
              icon: const Icon(Icons.smart_toy_outlined),
              onPressed: () => context.push(AppRoutes.aiAssistant),
            ),
          ],
        ),
        SliverPadding(
          padding: AppSpacing.screenPadding,
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              ReputationBadge(reputation: user.reputation, rank: user.rank)
                  .animate()
                  .fadeIn()
                  .slideX(begin: -0.1),
              const SizedBox(height: 16),
              _StatsRow(
                resolvedToday: resolvedToday,
                rank: user.rank.label,
                xp: user.xp,
              ).animate().fadeIn(delay: 100.ms),
              const SizedBox(height: 16),
              _QuickActions(onImpact: () => context.push(AppRoutes.impact)),
              const SizedBox(height: 16),
              _WeatherAlertsCard(),
              const SizedBox(height: 16),
              _EmergencyCard(),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Nearby Issues', style: Theme.of(context).textTheme.titleLarge),
                  TextButton(onPressed: () => context.push(AppRoutes.leaderboard), child: const Text('Leaderboard')),
                ],
              ),
              issuesAsync.when(
                loading: () => const Column(children: [IssueCardSkeleton(), IssueCardSkeleton()]),
                error: (e, _) => Text('Error: $e'),
                data: (issues) => Column(
                  children: issues
                      .take(3)
                      .map(
                        (issue) => IssueCard(
                          issue: issue,
                          onTap: () => context.push('/issue/${issue.id}'),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 16),
              Text('Trending', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              ...trending.take(2).map(
                    (issue) => IssueCard(
                      issue: issue,
                      onTap: () => context.push('/issue/${issue.id}'),
                    ),
                  ),
              const SizedBox(height: 80),
            ]),
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.resolvedToday, required this.rank, required this.xp});

  final int resolvedToday;
  final String rank;
  final int xp;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _StatCard(label: 'Resolved Today', value: '$resolvedToday', icon: Icons.check_circle)),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Your XP', value: '$xp', icon: Icons.star)),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Rank', value: rank.split(' ').first, icon: Icons.leaderboard)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.icon});

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.onImpact});

  final VoidCallback onImpact;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionChip(icon: Icons.volunteer_activism, label: 'Volunteers', onTap: () => context.push(AppRoutes.volunteer)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _ActionChip(icon: Icons.analytics_outlined, label: 'Impact', onTap: onImpact),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _ActionChip(icon: Icons.admin_panel_settings, label: 'Admin', onTap: () => context.push(AppRoutes.admin)),
        ),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          Icon(icon, color: AppColors.accent),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _WeatherAlertsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          const Icon(Icons.wb_sunny, color: AppColors.warning, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weather & Alerts', style: Theme.of(context).textTheme.titleMedium),
                const Text('72°F · Clear · No severe alerts', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmergencyCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Emergency Numbers', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: MockData.emergencyNumbers
                .map(
                  (e) => Chip(
                    avatar: const Icon(Icons.phone, size: 16, color: AppColors.danger),
                    label: Text('${e.$1}: ${e.$2}'),
                    backgroundColor: AppColors.danger.withValues(alpha: 0.08),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
