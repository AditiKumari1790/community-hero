import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/entities.dart';
import 'glass_card.dart';
import 'status_badge.dart';
import 'category_chip.dart';

class IssueCard extends StatelessWidget {
  const IssueCard({
    super.key,
    required this.issue,
    this.onTap,
  });

  final IssueEntity issue;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CategoryChip(category: issue.category),
              const Spacer(),
              StatusBadge(status: issue.status),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            issue.title,
            style: Theme.of(context).textTheme.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            issue.address,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.thumb_up_outlined, size: 16, color: AppColors.primary),
              const SizedBox(width: 4),
              Text('${issue.voteCount}'),
              const SizedBox(width: 16),
              Icon(Icons.comment_outlined, size: 16, color: AppColors.accent),
              const SizedBox(width: 4),
              Text('${issue.commentCount}'),
              const Spacer(),
              if (issue.aiConfidence > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'AI ${(issue.aiConfidence * 100).toInt()}%',
                    style: const TextStyle(fontSize: 11, color: AppColors.accent),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
