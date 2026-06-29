import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier() : super(const AppSettings()) {
    _load();
  }

  static const _keyDarkMode = 'dark_mode';
  static const _keyHighContrast = 'high_contrast';
  static const _keyLargeText = 'large_text';
  static const _keyOfflineMode = 'offline_mode';
  static const _keyOnboardingComplete = 'onboarding_complete';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = AppSettings(
      isDarkMode: prefs.getBool(_keyDarkMode) ?? false,
      highContrast: prefs.getBool(_keyHighContrast) ?? false,
      largeText: prefs.getBool(_keyLargeText) ?? false,
      offlineMode: prefs.getBool(_keyOfflineMode) ?? false,
      onboardingComplete: prefs.getBool(_keyOnboardingComplete) ?? false,
    );
  }

  Future<void> setDarkMode(bool value) async {
    state = state.copyWith(isDarkMode: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyDarkMode, value);
  }

  Future<void> setHighContrast(bool value) async {
    state = state.copyWith(highContrast: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyHighContrast, value);
  }

  Future<void> setLargeText(bool value) async {
    state = state.copyWith(largeText: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLargeText, value);
  }

  Future<void> setOfflineMode(bool value) async {
    state = state.copyWith(offlineMode: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOfflineMode, value);
  }

  Future<void> completeOnboarding() async {
    state = state.copyWith(onboardingComplete: true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingComplete, true);
  }
}

class AppSettings {
  const AppSettings({
    this.isDarkMode = false,
    this.highContrast = false,
    this.largeText = false,
    this.offlineMode = false,
    this.onboardingComplete = false,
  });

  final bool isDarkMode;
  final bool highContrast;
  final bool largeText;
  final bool offlineMode;
  final bool onboardingComplete;

  AppSettings copyWith({
    bool? isDarkMode,
    bool? highContrast,
    bool? largeText,
    bool? offlineMode,
    bool? onboardingComplete,
  }) {
    return AppSettings(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      highContrast: highContrast ?? this.highContrast,
      largeText: largeText ?? this.largeText,
      offlineMode: offlineMode ?? this.offlineMode,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
    );
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettings>(
  (ref) => SettingsNotifier(),
);

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Override in main.dart');
});
