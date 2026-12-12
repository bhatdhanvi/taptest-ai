abstract interface class ThemePreferencesDataSource {
  Future<String?> readPreference();
  Future<void> writePreference(String value);
}
