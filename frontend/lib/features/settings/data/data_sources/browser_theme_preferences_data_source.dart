import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/data_sources/theme_preferences_data_source.dart';

class BrowserThemePreferencesDataSource implements ThemePreferencesDataSource {
  BrowserThemePreferencesDataSource(this._storage);

  final SharedPreferencesAsync _storage;
  static const _key = 'taptest.appearance';

  @override
  Future<String?> readPreference() => _storage.getString(_key);

  @override
  Future<void> writePreference(String value) => _storage.setString(_key, value);
}
