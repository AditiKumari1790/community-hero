import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/entities.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/issues_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/timeline_widget.dart';

class IssueDetailScreen extends ConsumerWidget {
  const IssueDetailScreen({super.key, required this.issueId});

  final String issueId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issue = ref.watch(issueDetailProvider(issueId));
    if (issue == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(issue.title, maxLines: 1, overflow: TextOverflow.ellipsis),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      issue.category.markerColor.withValues(alpha: 0.6),
                      AppColors.primary.withValues(alpha: 0.4),
                    ],
                  ),
                ),
                child: const Center(child: Icon(Icons.image, size: 64, color: Colors.white54)),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    CategoryChip(category: issue.category),
                    const SizedBox(width: 8),
                    StatusBadge(status: issue.status),
                    const Spacer(),
                    if (issue.isVerified)
                      const Chip(
                        avatar: Icon(Icons.verified, size: 16, color: AppColors.primary),
                        label: Text('Verified'),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(issue.description, style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 16),
                _InfoGrid(issue: issue),
                const SizedBox(height: 24),
                Text('Status Timeline', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                GlassCard(child: TimelineWidget(entries: issue.timeline)),
                const SizedBox(height: 24),
                Text('Comments', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                GlassCard(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const CircleAvatar(child: Icon(Icons.person)),
                        title: const Text('Sarah Chen'),
                        subtitle: const Text('Thanks for reporting! Crew is on the way.'),
                      ),
                      ListTile(
                        leading: CircleAvatar(backgroundColor: AppColors.primary.withValues(alpha: 0.2), child: const Icon(Icons.badge)),
                        title: const Text('City Official'),
                        subtitle: const Text('Worker assigned. ETA 2 days.'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.thumb_up),
                        label: Text('Vote (${issue.voteCount})'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.verified_user),
                        label: const Text('Verify'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text('Similar Reports', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                const ListTile(
                  leading: Icon(Icons.compare),
                  title: Text('Pothole on Oak Ave'),
                  subtitle: Text('Resolved · 2 weeks ago'),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.issue});

  final IssueEntity issue;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 2.2,
      children: [
        _InfoTile(icon: Icons.location_on, label: issue.address),
        _InfoTile(icon: Icons.priority_high, label: 'Priority: ${issue.priority}'),
        _InfoTile(icon: Icons.schedule, label: issue.eta != null ? 'ETA: ${issue.eta!.day}/${issue.eta!.month}' : 'ETA: TBD'),
        _InfoTile(icon: Icons.warning, label: 'Risk: ${issue.riskScore}/100'),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 12), maxLines: 2, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
