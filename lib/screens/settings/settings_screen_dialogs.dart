import 'package:fluent_ui/fluent_ui.dart';

import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;

import '../../models/models.dart';
import '../../utilities/utilities.dart';

class CreateProfileDialog extends StatelessWidget {
  CreateProfileDialog({super.key, required this.templates});
  final List<UserProfile> templates;

  final ValueNotifier<int> selected = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 368),
      title: Text(l10n.createNewProfile),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ValueListenableBuilder<int>(
            valueListenable: selected,
            builder: (context, value, _) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${l10n.template}: '),
                  ComboBox<int>(
                    value: value,
                    popupConstraints: const BoxConstraints(maxHeight: 240),
                    onChanged: (choice) {
                      if (choice != null) selected.value = choice;
                    },
                    items: List.from(
                      templates.map(
                        (e) => ComboBoxItem(value: e.id, child: Text(e.name)),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      actions: [
        Button(
          child: Text(l10n.cancel),
          onPressed: () => Navigator.pop(context),
        ),
        FilledButton(
          child: Text(l10n.continueStr),
          onPressed: () {
            Navigator.pop(context, selected.value);
          },
        ),
      ],
    );
  }
}

class DeleteDialog extends StatelessWidget {
  const DeleteDialog(this.title, this.item, {super.key});

  final String title;
  final String item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ContentDialog(
      title: Text(l10n.deleteItem(title)),
      content: Text(l10n.deleteItemConfirmation(item)),
      actions: [
        Button(
          child: Text(l10n.cancel),
          onPressed: () => Navigator.pop(context, false),
        ),
        FilledButton(
          child: Text(l10n.yes),
          onPressed: () => Navigator.pop(context, true),
        ),
      ],
    );
  }
}

class NewUpdateDialog extends StatelessWidget {
  const NewUpdateDialog(this.appUpdate, {super.key});

  final AppUpdate appUpdate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ContentDialog(
      constraints: kDefaultContentDialogConstraints.copyWith(maxWidth: 480),
      title: Text(l10n.checkUpdate),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        //shrinkWrap: true,
        children: [
          if (appUpdate.isOutdated) ...[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(FluentIcons.ringer_solid),
                const SizedBox(width: 6),
                Text(l10n.newVersionAvailable(appUpdate.info['tag_name'])),
              ],
            ),
            Flexible(
              child: Markdown(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                data: appUpdate.info['body'],
                extensionSet: md.ExtensionSet(
                  md.ExtensionSet.gitHubWeb.blockSyntaxes,
                  md.ExtensionSet.gitHubWeb.inlineSyntaxes,
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (appUpdate.isModifiersOutdated) ...[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(FluentIcons.ringer_solid),
                const SizedBox(width: 6),
                Text(l10n.newModifiersAvailable),
              ],
            ),
          ],
          if (appUpdate.isPatternsOutdated) ...[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(FluentIcons.ringer_solid),
                const SizedBox(width: 6),
                Text(l10n.newPatternsAvailable),
              ],
            ),
          ],
        ],
      ),
      actions: [
        Button(
          child: Text(l10n.okay),
          onPressed: () => Navigator.pop(context, false),
        ),
        FilledButton(
          child: Text(l10n.download),
          onPressed: () => Navigator.pop(context, true),
        ),
      ],
    );
  }
}
