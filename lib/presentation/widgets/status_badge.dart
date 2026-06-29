import 'package:flutter/material.dart';
import '../../core/constants/enums.dart';
import '../../core/theme/app_colors.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final IssueStatus status;

  Color get _color {
    switch (status) {
      case IssueStatus.resolved:
      case IssueStatus.closed:
        return AppColors.primary;
      case IssueStatus.rejected:
        return AppColors.danger;
      case IssueStatus.inProgress:
      case IssueStatus.workerAssigned:
        return AppColors.warning;
      case IssueStatus.aiVerified:
      case IssueStatus.communityVerified:
        return AppColors.accent;
      default:
        return AppColors.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withValues(alpha: 0.4)),
      ),
      child: Text(
        status.label,
        style: TextStyle(color: _color, fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}
