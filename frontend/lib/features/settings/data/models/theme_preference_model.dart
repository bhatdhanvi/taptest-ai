import '../../domain/entities/theme_preference.dart';

class ThemePreferenceModel {
  ThemePreferenceModel.fromStorage(String? value)
    : value = value ?? ThemePreference.system.name;

  ThemePreferenceModel.fromEntity(ThemePreference preference)
    : value = preference.name;

  final String value;

  ThemePreference toEntity() =>
      ThemePreference.values.asNameMap()[value] ?? ThemePreference.system;
}
