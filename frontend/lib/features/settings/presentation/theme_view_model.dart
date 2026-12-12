import 'package:flutter/foundation.dart';

import '../domain/entities/theme_preference.dart';
import '../domain/use_cases/load_theme_preference.dart';
import '../domain/use_cases/save_theme_preference.dart';

class ThemeViewModel extends ChangeNotifier {
  ThemeViewModel(this._loadPreference, this._savePreference);

  final LoadThemePreference _loadPreference;
  final SaveThemePreference _savePreference;
  ThemePreference _preference = ThemePreference.system;
  bool _saving = false;
  String? _error;

  ThemePreference get preference => _preference;
  bool get saving => _saving;
  String? get error => _error;

  Future<void> load() async {
    try {
      _preference = await _loadPreference();
    } on Exception {
      _error = 'Could not load the saved appearance.';
    }
    notifyListeners();
  }

  Future<void> select(ThemePreference preference) async {
    if (_saving || preference == _preference) return;
    _saving = true;
    _error = null;
    notifyListeners();

    try {
      await _savePreference(preference);
      _preference = preference;
    } on Exception {
      _error = 'Could not save the appearance. Try again.';
    } finally {
      _saving = false;
      notifyListeners();
    }
  }
}
