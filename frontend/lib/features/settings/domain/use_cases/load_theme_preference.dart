import '../entities/theme_preference.dart';
import '../repositories/theme_preferences_repository.dart';

class LoadThemePreference {
  const LoadThemePreference(this._repository);

  final ThemePreferencesRepository _repository;

  Future<ThemePreference> call() => _repository.load();
}
