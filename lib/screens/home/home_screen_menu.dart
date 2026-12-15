import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';

import 'package:file_selector/file_selector.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_data.dart';
import '../../models/models.dart';
import '../../utilities/utilities.dart';

class HomeScreenMenuBar extends ConsumerWidget {
  const HomeScreenMenuBar({super.key, required this.selectedID});
  final ValueNotifier<int?> selectedID;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shows = ref.watch(showListProvider);
    final tasks = ref.read(taskListProvider);
    final profiles = ref.watch(userProfilesProvider);
    final l10n = AppLocalizations.of(context);

    return CommandBarCard(
      child: ValueListenableBuilder<int?>(
        valueListenable: selectedID,
        builder: (context, id, _) {
          return Row(
            children: [
              Flexible(
                child: CommandBar(
                  overflowBehavior: CommandBarOverflowBehavior.scrolling,
                  overflowItemAlignment: MainAxisAlignment.end,
                  primaryItems: [
                    CommandBarButton(
                      icon: const Icon(FluentIcons.fabric_new_folder),
                      label: Text(l10n.addFolder),
                      onPressed: () async => await _openFolder(context, ref),
                    ),
                    CommandBarButton(
                      icon: const Icon(FluentIcons.delete),
                      label: Text(l10n.removeAll),
                      onPressed: shows.items.isEmpty
                          ? null
                          : () {
                              shows.removeAll();
                              selectedID.value = null;
                            },
                    ),
                    CommandBarButton(
                      icon: const Icon(FluentIcons.build_queue_new),
                      label: Text(l10n.addToQueue),
                      onPressed: selectedID.value != null
                          ? () => tasks.add(
                              shows.items[selectedID.value]!.copyWith(),
                            )
                          : null,
                    ),
                  ],
                ),
              ),
              if (selectedID.value != null)
                ProviderScope(
                  overrides: [
                    currentShowProvider.overrideWith(
                      (ref) => shows.items[selectedID.value]!,
                      disposeNotifier: false,
                    ),
                  ],
                  child: Consumer(
                    builder: (context, ref, child) {
                      final show = ref.watch(currentShowProvider);
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(FluentIcons.boards),
                          const SizedBox(width: 6),
                          Text('${l10n.profiles}:'),
                          const SizedBox(width: 6),
                          ComboBox<UserProfile>(
                            value: show.profile,
                            items: List.from(
                              profiles.items.values.map(
                                (e) => ComboBoxItem<UserProfile>(
                                  value: e,
                                  child: Text(e.name),
                                ),
                              ),
                            ),
                            onChanged: (value) {
                              if (value != null) {
                                show.updateProfile(value);
                              }
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _openFolder(BuildContext context, WidgetRef ref) async {
    final shows = ref.read(showListProvider);
    final paths = await getDirectoryPaths();

    await shows.add(paths);
  }
}
