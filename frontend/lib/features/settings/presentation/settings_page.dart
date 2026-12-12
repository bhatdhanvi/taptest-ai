import 'package:material_ui/material_ui.dart';

import '../../../app/workspace_page.dart';
import '../domain/entities/theme_preference.dart';
import 'theme_view_model.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.viewModel});

  final ThemeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WorkspacePage(
      title: 'Settings',
      description: 'Manage preferences for this browser.',
      child: Align(
        alignment: Alignment.topLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: WorkspacePanel(
            child: ListenableBuilder(
              listenable: viewModel,
              builder: (context, _) {
                final error = viewModel.error;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                      child: Text(
                        'Appearance',
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    const Divider(height: 1),
                    RadioGroup<ThemePreference>(
                      groupValue: viewModel.preference,
                      onChanged: (value) {
                        if (value != null) viewModel.select(value);
                      },
                      child: Column(
                        children: [
                          for (final (preference, label, icon) in [
                            (
                              ThemePreference.system,
                              'System',
                              Icons.settings_brightness_outlined,
                            ),
                            (
                              ThemePreference.light,
                              'Light',
                              Icons.light_mode_outlined,
                            ),
                            (
                              ThemePreference.dark,
                              'Dark',
                              Icons.dark_mode_outlined,
                            ),
                          ])
                            RadioListTile<ThemePreference>(
                              value: preference,
                              title: Text(label),
                              secondary: Icon(icon),
                              enabled: !viewModel.saving,
                            ),
                        ],
                      ),
                    ),
                    if (error != null)
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            error,
                            style: TextStyle(color: theme.colorScheme.error),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
