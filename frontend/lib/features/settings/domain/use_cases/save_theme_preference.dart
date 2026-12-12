import '../entities/theme_preference.dart';
import '../repositories/theme_preferences_repository.dart';

class SaveThemePreference {
  const SaveThemePreference(this._repository);

  final ThemePreferencesRepository _repository;

  Future<void> call(ThemePreference preference) => _repository.save(preference);
}
