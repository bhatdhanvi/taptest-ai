import 'package:material_ui/material_ui.dart';

enum WorkspaceRoute {
  dashboard('/', 'Dashboard', Icons.space_dashboard_outlined, ''),
  projects(
    '/projects',
    'Projects',
    Icons.folder_outlined,
    'Create projects and register Android test targets.',
  ),
  aiWorkspace(
    '/ai-workspace',
    'AI Workspace',
    Icons.auto_awesome_outlined,
    'Analyze requirements and review test coverage.',
  ),
  requirements(
    '/requirements',
    'Requirements',
    Icons.description_outlined,
    'Review requirements and acceptance criteria.',
  ),
  testCases(
    '/test-cases',
    'Test Cases',
    Icons.checklist_outlined,
    'Design, review and approve test cases.',
  ),
  automationStudio(
    '/automation',
    'Automation Studio',
    Icons.code_outlined,
    'Review and approve versioned automation plans.',
  ),
  executionCenter(
    '/executions',
    'Execution Center',
    Icons.play_circle_outline,
    'Track Android test runs and their evidence.',
  ),
  investigations(
    '/investigations',
    'Investigations',
    Icons.search_outlined,
    'Review failures and their supporting evidence.',
  ),
  qualityReports(
    '/reports',
    'Quality Reports',
    Icons.bar_chart_outlined,
    'Review coverage and test outcomes.',
  ),
  settings('/settings', 'Settings', Icons.settings_outlined, '');

  const WorkspaceRoute(this.path, this.label, this.icon, this.description);

  final String path;
  final String label;
  final IconData icon;
  final String description;
}
