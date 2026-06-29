import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/glass_card.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
                SwitchListTile(
                  title: const Text('Dark Mode'),
                  value: settings.isDarkMode,
                  onChanged: notifier.setDarkMode,
                ),
                SwitchListTile(
                  title: const Text('High Contrast'),
                  value: settings.highContrast,
                  onChanged: notifier.setHighContrast,
                ),
                SwitchListTile(
                  title: const Text('Large Text'),
                  value: settings.largeText,
                  onChanged: notifier.setLargeText,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Accessibility & Offline', style: Theme.of(context).textTheme.titleMedium),
                SwitchListTile(
                  title: const Text('Offline Mode'),
                  subtitle: const Text('Queue reports for sync when online'),
                  value: settings.offlineMode,
                  onChanged: notifier.setOfflineMode,
                ),
                ListTile(
                  leading: const Icon(Icons.security),
                  title: const Text('Encrypted Preferences'),
                  subtitle: const Text('Secure storage stub enabled'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
