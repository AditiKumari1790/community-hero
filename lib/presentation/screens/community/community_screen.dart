import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Community')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Section(title: 'Forums', children: [
            _CommunityTile(icon: Icons.forum, title: 'Neighborhood Watch', subtitle: '342 members · 12 new posts'),
            _CommunityTile(icon: Icons.forum, title: 'Road Safety', subtitle: '128 members · 5 new posts'),
          ]),
          const SizedBox(height: 16),
          _Section(title: 'Polls', children: [
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Priority for next fix?', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  _PollOption(label: 'Potholes on Main St', percent: 45),
                  _PollOption(label: 'Streetlight repairs', percent: 30),
                  _PollOption(label: 'Park cleanup', percent: 25),
                ],
              ),
            ),
          ]),
          const SizedBox(height: 16),
          _Section(title: 'Groups', children: [
            _CommunityTile(icon: Icons.group, title: 'Downtown Volunteers', subtitle: '24 active today'),
            _CommunityTile(icon: Icons.group, title: 'Green City Initiative', subtitle: '56 active today'),
          ]),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }
}

class _CommunityTile extends StatelessWidget {
  const _CommunityTile({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: AppColors.primary.withValues(alpha: 0.15), child: Icon(icon, color: AppColors.primary)),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class _PollOption extends StatelessWidget {
  const _PollOption({required this.label, required this.percent});

  final String label;
  final int percent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(label), Text('$percent%')],
          ),
          LinearProgressIndicator(value: percent / 100, color: AppColors.secondary),
        ],
      ),
    );
  }
}
