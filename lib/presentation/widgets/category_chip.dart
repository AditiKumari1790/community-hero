import 'package:flutter/material.dart';
import '../../core/constants/enums.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.category, this.selected = false});

  final IssueCategory category;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: category.markerColor.withValues(alpha: selected ? 0.35 : 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: category.markerColor.withValues(alpha: selected ? 0.8 : 0.5),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: category.markerColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            category.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: category.markerColor.computeLuminance() > 0.5
                  ? Colors.black87
                  : category.markerColor,
            ),
          ),
        ],
      ),
    );
  }
}
