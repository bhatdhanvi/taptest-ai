import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/dashboard/presentation/dashboard_page.dart';
import '../features/settings/domain/entities/theme_preference.dart';
import '../features/settings/presentation/settings_page.dart';
import '../features/settings/presentation/theme_view_model.dart';
import 'workspace_page.dart';
import 'workspace_routes.dart';
import 'workspace_shell.dart';
import 'workspace_theme.dart';

class WorkspaceApp extends StatefulWidget {
  const WorkspaceApp({super.key, required this.themeViewModel});

  final ThemeViewModel themeViewModel;

  @override
  State<WorkspaceApp> createState() => _WorkspaceAppState();
}

class _WorkspaceAppState extends State<WorkspaceApp> {
  late final _router = GoRouter(
    errorBuilder: (context, state) => Scaffold(
      body: WorkspacePage(
        title: 'Page unavailable',
        description: 'This address does not match a workspace page.',
        child: Align(
          alignment: Alignment.centerLeft,
          child: FilledButton(
            onPressed: () => context.goNamed(WorkspaceRoute.dashboard.name),
            child: const Text('Go to dashboard'),
          ),
        ),
      ),
    ),
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            WorkspaceShell(location: state.uri.path, child: child),
        routes: [
          for (final route in WorkspaceRoute.values)
            GoRoute(
              name: route.name,
              path: route.path,
              pageBuilder: (context, state) => NoTransitionPage(
                key: state.pageKey,
                child: switch (route) {
                  WorkspaceRoute.dashboard => DashboardPage(
                    projectsRoute: WorkspaceRoute.projects.name,
                    executionRoute: WorkspaceRoute.executionCenter.name,
                  ),
                  WorkspaceRoute.settings => SettingsPage(
                    viewModel: widget.themeViewModel,
                  ),
                  _ => WorkspacePage(
                    title: route.label,
                    description: route.description,
                    child: const WorkspacePanel(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'This feature is planned for a later phase.',
                        ),
                      ),
                    ),
                  ),
                },
              ),
            ),
        ],
      ),
    ],
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.themeViewModel,
      builder: (context, _) => MaterialApp.router(
        title: 'TapTest AI',
        debugShowCheckedModeBanner: false,
        theme: WorkspaceTheme.build(Brightness.light),
        darkTheme: WorkspaceTheme.build(Brightness.dark),
        themeMode: switch (widget.themeViewModel.preference) {
          ThemePreference.system => ThemeMode.system,
          ThemePreference.light => ThemeMode.light,
          ThemePreference.dark => ThemeMode.dark,
        },
        routerConfig: _router,
      ),
    );
  }
}
