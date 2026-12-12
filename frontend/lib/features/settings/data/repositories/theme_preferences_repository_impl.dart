import '../../domain/data_sources/theme_preferences_data_source.dart';
import '../../domain/entities/theme_preference.dart';
import '../../domain/repositories/theme_preferences_repository.dart';
import '../models/theme_preference_model.dart';

class ThemePreferencesRepositoryImpl implements ThemePreferencesRepository {
  const ThemePreferencesRepositoryImpl(this._dataSource);

  final ThemePreferencesDataSource _dataSource;

  @override
  Future<ThemePreference> load() async {
    final model = ThemePreferenceModel.fromStorage(
      await _dataSource.readPreference(),
    );
    return model.toEntity();
  }

  @override
  Future<void> save(ThemePreference preference) {
    final model = ThemePreferenceModel.fromEntity(preference);
    return _dataSource.writePreference(model.value);
  }
}
