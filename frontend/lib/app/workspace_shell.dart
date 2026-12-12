import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'workspace_routes.dart';
import 'workspace_theme.dart';

class WorkspaceShell extends StatelessWidget {
  const WorkspaceShell({
    super.key,
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final current = WorkspaceRoute.values.firstWhere(
      (route) => route.path == location,
      orElse: () => WorkspaceRoute.dashboard,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < WorkspaceTheme.desktopBreakpoint;
        final nav = _Sidebar(current: current, drawer: compact);
        if (compact) {
          return Scaffold(
            appBar: AppBar(title: const Text('TapTest AI')),
            drawer: Drawer(child: nav),
            body: child,
          );
        }

        final colors = Theme.of(context).colorScheme;
        return Scaffold(
          body: Row(
            children: [
              SizedBox(width: WorkspaceTheme.navigationWidth, child: nav),
              VerticalDivider(width: 1, color: colors.outlineVariant),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Material(
                      color: colors.surface,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 18,
                        ),
                        child: Text('QA Workspace'),
                      ),
                    ),
                    Divider(height: 1, color: colors.outlineVariant),
                    Expanded(child: child),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.current, required this.drawer});

  final WorkspaceRoute current;
  final bool drawer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: colors.surface,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 0, 6, 22),
              child: Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.touch_app_outlined,
                        color: colors.onPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'TapTest AI',
                      style: theme.textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            for (final route in WorkspaceRoute.values) ...[
              if (route == WorkspaceRoute.settings) const Divider(height: 24),
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: ListTile(
                  leading: Icon(route.icon, size: 20),
                  title: Text(route.label),
                  selected: current == route,
                  selectedTileColor: colors.secondaryContainer,
                  selectedColor: colors.onSecondaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  minTileHeight: 46,
                  onTap: () {
                    final router = GoRouter.of(context);
                    if (drawer) Scaffold.of(context).closeDrawer();
                    if (route != current) router.goNamed(route.name);
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
