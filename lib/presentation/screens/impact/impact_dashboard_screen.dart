import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class ImpactDashboardScreen extends StatelessWidget {
  const ImpactDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Impact Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: _ImpactCard(label: 'Issues Resolved', value: '1,247', trend: '+12%')),
                const SizedBox(width: 12),
                Expanded(child: _ImpactCard(label: 'Avg Resolution', value: '3.2 days', trend: '-8%')),
              ],
            ),
            const SizedBox(height: 16),
            Text('Issues by Category', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            GlassCard(
              child: SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: 100,
                    barTouchData: BarTouchData(enabled: false),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, _) {
                            const labels = ['Road', 'Light', 'Trash', 'Water', 'Other'];
                            if (value.toInt() >= labels.length) return const SizedBox();
                            return Text(labels[value.toInt()], style: const TextStyle(fontSize: 10));
                          },
                        ),
                      ),
                      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    barGroups: [
                      _bar(0, 85, AppColors.primary),
                      _bar(1, 62, AppColors.warning),
                      _bar(2, 45, AppColors.secondary),
                      _bar(3, 70, AppColors.accent),
                      _bar(4, 38, AppColors.textSecondary),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Department Performance', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            GlassCard(
              child: SizedBox(
                height: 180,
                child: PieChart(
                  PieChartData(
                    sections: [
                      PieChartSectionData(value: 35, color: AppColors.primary, title: 'Public Works'),
                      PieChartSectionData(value: 25, color: AppColors.accent, title: 'Utilities'),
                      PieChartSectionData(value: 20, color: AppColors.secondary, title: 'Sanitation'),
                      PieChartSectionData(value: 20, color: AppColors.warning, title: 'Traffic'),
                    ],
                    sectionsSpace: 2,
                    centerSpaceRadius: 30,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Heatmap Insights', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Container(
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary.withValues(alpha: 0.2),
                          AppColors.warning.withValues(alpha: 0.6),
                          AppColors.danger.withValues(alpha: 0.8),
                        ],
                      ),
                    ),
                    child: const Center(child: Text('High-density issue zones: Downtown, Industrial Park')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _bar(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [BarChartRodData(toY: y, color: color, width: 16, borderRadius: BorderRadius.circular(4))],
    );
  }
}

class _ImpactCard extends StatelessWidget {
  const _ImpactCard({required this.label, required this.value, required this.trend});

  final String label;
  final String value;
  final String trend;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(trend, style: TextStyle(fontSize: 12, color: trend.startsWith('+') ? AppColors.primary : AppColors.accent)),
        ],
      ),
    );
  }
}
