import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/workspace_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({
    super.key,
    required this.projectsRoute,
    required this.executionRoute,
  });

  final String projectsRoute;
  final String executionRoute;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return WorkspacePage(
      title: 'Dashboard',
      description: 'Review Android QA activity across your projects.',
      child: WorkspacePanel(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Icon(
                    Icons.fact_check_outlined,
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'No workflow activity yet',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              const Text(
                'Workflows and their latest test results will appear here.',
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  FilledButton.tonal(
                    onPressed: () => context.goNamed(projectsRoute),
                    child: const Text('View projects'),
                  ),
                  OutlinedButton(
                    onPressed: () => context.goNamed(executionRoute),
                    child: const Text('View executions'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
