import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class VolunteerDashboardScreen extends StatelessWidget {
  const VolunteerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Volunteer Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your Impact', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ImpactStat(icon: Icons.check_circle, label: 'Verified', value: '24'),
                    _ImpactStat(icon: Icons.groups, label: 'Events', value: '8'),
                    _ImpactStat(icon: Icons.timer, label: 'Hours', value: '42'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Nearby Tasks', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...['Verify pothole report', 'Community cleanup - Oak Park', 'Assist with streetlight survey'].map(
            (task) => GlassCard(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.volunteer_activism, color: AppColors.primary),
                title: Text(task),
                subtitle: const Text('0.5 mi away · 30 min est.'),
                trailing: ElevatedButton(onPressed: () {}, child: const Text('Accept')),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImpactStat extends StatelessWidget {
  const _ImpactStat({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.secondary, size: 28),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }
}
