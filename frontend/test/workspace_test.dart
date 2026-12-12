import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:taptest_workspace/app/workspace_app.dart';
import 'package:taptest_workspace/features/settings/data/repositories/theme_preferences_repository_impl.dart';
import 'package:taptest_workspace/features/settings/domain/data_sources/theme_preferences_data_source.dart';
import 'package:taptest_workspace/features/settings/domain/use_cases/load_theme_preference.dart';
import 'package:taptest_workspace/features/settings/domain/use_cases/save_theme_preference.dart';
import 'package:taptest_workspace/features/settings/presentation/theme_view_model.dart';

class _MemoryThemePreferencesDataSource implements ThemePreferencesDataSource {
  String? value;

  @override
  Future<String?> readPreference() async => value;

  @override
  Future<void> writePreference(String value) async => this.value = value;
}

ThemeViewModel _createViewModel(ThemePreferencesDataSource dataSource) {
  final repository = ThemePreferencesRepositoryImpl(dataSource);
  return ThemeViewModel(
    LoadThemePreference(repository),
    SaveThemePreference(repository),
  );
}

void main() {
  testWidgets('switches themes and restores the saved choice on startup', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1200, 850));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final storage = _MemoryThemePreferencesDataSource()..value = 'unknown-mode';
    final viewModel = _createViewModel(storage);
    await viewModel.load();
    await tester.pumpWidget(WorkspaceApp(themeViewModel: viewModel));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.system,
    );
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    for (final (label, mode) in [
      ('Dark', ThemeMode.dark),
      ('Light', ThemeMode.light),
      ('System', ThemeMode.system),
      ('Dark', ThemeMode.dark),
    ]) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        mode,
      );
    }

    await tester.pumpWidget(const SizedBox());
    expect(storage.value, 'dark');
    final newViewModel = _createViewModel(storage);
    await newViewModel.load();
    await tester.pumpWidget(WorkspaceApp(themeViewModel: newViewModel));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
  });

  testWidgets('opens a named destination from the compact navigation', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 760));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final viewModel = _createViewModel(_MemoryThemePreferencesDataSource());
    await tester.pumpWidget(WorkspaceApp(themeViewModel: viewModel));
    await tester.pumpAndSettle();

    expect(find.text('No workflow activity yet'), findsOneWidget);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Requirements'));
    await tester.pumpAndSettle();

    expect(
      find.text('Review requirements and acceptance criteria.'),
      findsOneWidget,
    );
    expect(find.text('No workflow activity yet'), findsNothing);
  });
}
