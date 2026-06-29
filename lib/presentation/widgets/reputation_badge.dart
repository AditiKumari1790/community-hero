import 'package:flutter/material.dart';
import '../../core/constants/enums.dart';
import '../../core/theme/app_colors.dart';

class ReputationBadge extends StatelessWidget {
  const ReputationBadge({
    super.key,
    required this.reputation,
    required this.rank,
  });

  final int reputation;
  final HeroRank rank;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.military_tech, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rank.label,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
              ),
              Text(
                '$reputation rep',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
