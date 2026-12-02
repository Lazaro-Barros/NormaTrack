import 'package:shared_preferences/shared_preferences.dart';

import '../domain/update.dart';

class SharedPrefsUpdateSettings implements UpdateSettings {
  SharedPrefsUpdateSettings([SharedPreferencesAsync? prefs])
    : _prefs = prefs ?? SharedPreferencesAsync();

  static const lastCheckKey = 'update.last_check_at';

  final SharedPreferencesAsync _prefs;

  @override
  Future<DateTime?> lastCheckAt() async {
    final value = await _prefs.getString(lastCheckKey);
    return value == null ? null : DateTime.tryParse(value)?.toUtc();
  }

  @override
  Future<void> setLastCheckAt(DateTime at) =>
      _prefs.setString(lastCheckKey, at.toUtc().toIso8601String());
}
