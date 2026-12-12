import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/workspace_app.dart';
import 'features/settings/data/data_sources/browser_theme_preferences_data_source.dart';
import 'features/settings/data/repositories/theme_preferences_repository_impl.dart';
import 'features/settings/domain/use_cases/load_theme_preference.dart';
import 'features/settings/domain/use_cases/save_theme_preference.dart';
import 'features/settings/presentation/theme_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  final dataSource = BrowserThemePreferencesDataSource(
    SharedPreferencesAsync(),
  );
  final repository = ThemePreferencesRepositoryImpl(dataSource);
  final viewModel = ThemeViewModel(
    LoadThemePreference(repository),
    SaveThemePreference(repository),
  );
  await viewModel.load();
  runApp(WorkspaceApp(themeViewModel: viewModel));
}
