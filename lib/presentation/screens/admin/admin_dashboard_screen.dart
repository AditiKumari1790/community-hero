import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/gradient_button.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _RoleGateBanner(),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _AdminStat(label: 'Open Issues', value: '47', color: AppColors.warning)),
                const SizedBox(width: 12),
                Expanded(child: _AdminStat(label: 'In Progress', value: '23', color: AppColors.accent)),
                const SizedBox(width: 12),
                Expanded(child: _AdminStat(label: 'Resolved', value: '156', color: AppColors.primary)),
              ],
            ),
            const SizedBox(height: 24),
            Text('Pending Assignments', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            ...List.generate(3, (i) {
              return GlassCard(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text('Issue #${1000 + i} - Requires assignment'),
                  subtitle: const Text('AI Priority: High · Dept: Public Works'),
                  trailing: GradientButton(
                    label: 'Assign',
                    width: 100,
                    onPressed: () {},
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            Text('Department Performance', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            GlassCard(
              child: Column(
                children: [
                  _DeptRow(name: 'Public Works', resolved: 45, pending: 12),
                  _DeptRow(name: 'Utilities', resolved: 32, pending: 8),
                  _DeptRow(name: 'Sanitation', resolved: 28, pending: 5),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleGateBanner extends StatelessWidget {
  const _RoleGateBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
      ),
      child: const Row(
        children: [
          Icon(Icons.admin_panel_settings, color: AppColors.warning),
          SizedBox(width: 8),
          Expanded(child: Text('Role-gated: Admin access required in production')),
        ],
      ),
    );
  }
}

class _AdminStat extends StatelessWidget {
  const _AdminStat({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _DeptRow extends StatelessWidget {
  const _DeptRow({required this.name, required this.resolved, required this.pending});

  final String name;
  final int resolved;
  final int pending;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Text(name)),
          Text('$resolved resolved'),
          const SizedBox(width: 12),
          Text('$pending pending', style: const TextStyle(color: AppColors.warning)),
        ],
      ),
    );
  }
}
