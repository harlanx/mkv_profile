import 'package:fluent_ui/fluent_ui.dart';

import '../../utilities/utilities.dart';
import 'settings_sections/preferences_section.dart';
import 'settings_sections/personalization_section.dart';
import 'settings_sections/misc_section.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ScaffoldPage.scrollable(
      // Keep the page's widget identity without making this key part of the
      // PageStorage path shared by the ListView and its expanders. Expanders
      // store bools in PageStorage, while the ListView stores a double offset.
      key: const ValueKey('Settings'),
      padding: const EdgeInsets.symmetric(horizontal: 25),
      header: PageHeader(title: Text(l10n.settings)),
      children: const [
        PreferencesSection(),
        PersonalizationSection(),
        MiscSection(),
      ],
    );
  }
}
