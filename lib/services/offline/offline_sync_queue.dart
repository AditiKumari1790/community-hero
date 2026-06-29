import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Offline sync queue stub for pending operations.
class OfflineSyncQueue {
  OfflineSyncQueue(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'offline_sync_queue';

  Future<List<Map<String, dynamic>>> getPending() async {
    final raw = _prefs.getStringList(_key) ?? [];
    return raw.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
  }

  Future<void> enqueue(Map<String, dynamic> operation) async {
    final pending = _prefs.getStringList(_key) ?? [];
    pending.add(jsonEncode(operation));
    await _prefs.setStringList(_key, pending);
  }

  Future<void> clear() async {
    await _prefs.remove(_key);
  }
}

/// Encrypted preferences stub - use flutter_secure_storage in production.
class SecurePrefsService {
  Future<void> write(String key, String value) async {}
  Future<String?> read(String key) async => null;
}
