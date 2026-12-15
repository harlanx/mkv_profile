import 'package:material_ui/material_ui.dart' as mt;
import 'package:fluent_ui/fluent_ui.dart';

import 'package:desktop_drop/desktop_drop.dart';
import 'package:multi_split_view/multi_split_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_selector/file_selector.dart';

import '../../data/app_data.dart';
import '../../models/models.dart';
import '../../services/app_services.dart';
import '../../utilities/utilities.dart';
import 'home_screen_menu.dart';
import 'home_screen_dialogs.dart';
import 'home_track_nodes.dart';
import 'ai_suggestions_dialog.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _isDragging = ValueNotifier<bool>(false);
  final _selectedID = ValueNotifier<int?>(null);

  late final _splitViewCtrl = MultiSplitViewController(
    areas: [
      Area(
        size: AppData.appSettings.folderPanelWidth,
        min: 300,
        builder: (context, area) =>
            InputPanel(isDragging: _isDragging, selectedID: _selectedID),
      ),
      Area(
        size: AppData.appSettings.infoPanelWidth,
        min: 500,
        builder: (context, area) => InfoPanel(selectedID: _selectedID),
      ),
    ],
  );

  @override
  void dispose() {
    _isDragging.dispose();
    _selectedID.dispose();
    _splitViewCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldPage(
      padding: EdgeInsets.zero,
      header: HomeScreenMenuBar(selectedID: _selectedID),
      content: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final showList = ref.watch(showListProvider);
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);

    if (showList.items.isEmpty) {
      return DropTarget(
        enable: showList.items.isEmpty,
        onDragEntered: (detail) => _isDragging.value = true,
        onDragExited: (detail) => _isDragging.value = false,
        onDragDone: (xfile) async {
          await showList.add(xfile.files.map((e) => e.path).toList());
        },
        child: ValueListenableBuilder<bool>(
          valueListenable: _isDragging,
          builder: (context, dragging, _) {
            return Container(
              padding: const EdgeInsets.all(5.0),
              color: dragging
                  ? theme.resources.textFillColorDisabled.withValues(
                      alpha: 0.15,
                    )
                  : null,
              child: Center(
                child: Text(
                  l10n.dropFoldersHere,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),
      );
    }
    return MultiSplitViewTheme(
      data: MultiSplitViewThemeData(dividerThickness: 3),
      child: MultiSplitView(
        controller: _splitViewCtrl,
        antiAliasingWorkaround: true,
        axis: Axis.horizontal,
        dividerBuilder: (p0, p1, p2, p3, p4, p5) {
          return Divider(
            direction: Axis.vertical,
            style: DividerThemeData(
              decoration: BoxDecoration(color: theme.cardColor),
            ),
          );
        },
        onDividerDragUpdate: (index) {
          AppData.appSettings.folderPanelWidth =
              _splitViewCtrl.areas[0].size ?? 300;
          AppData.appSettings.infoPanelWidth =
              _splitViewCtrl.areas[1].size ?? 500;
        },
      ),
    );
  }
}

class InputPanel extends StatefulWidget {
  const InputPanel({
    super.key,
    required this.isDragging,
    required this.selectedID,
  });

  final ValueNotifier<bool> isDragging;
  final ValueNotifier<int?> selectedID;

  @override
  State<InputPanel> createState() => _InputPanelState();
}

class _InputPanelState extends State<InputPanel> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);

    return Consumer(
      builder: (context, ref, child) {
        final listNotifier = ref.watch(showListProvider);
        return DropTarget(
          onDragEntered: (detail) => widget.isDragging.value = true,
          onDragExited: (detail) => widget.isDragging.value = false,
          onDragDone: (xfile) async {
            await listNotifier.add(xfile.files.map((e) => e.path).toList());
          },
          child: ValueListenableBuilder<bool>(
            valueListenable: widget.isDragging,
            builder: (context, dragging, _) {
              return Container(
                margin: const EdgeInsets.all(5.0),
                decoration: ShapeDecoration(
                  color: dragging
                      ? theme.resources.textFillColorDisabled.withValues(
                          alpha: 0.15,
                        )
                      : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                ),
                child: Scrollbar(
                  controller: _controller,
                  thumbVisibility: true,
                  style: const ScrollbarThemeData(
                    thickness: 2.0,
                    hoveringThickness: 5.0,
                    radius: Radius.zero,
                    hoveringRadius: Radius.circular(5.0),
                    mainAxisMargin: 0.0,
                    hoveringMainAxisMargin: 0.0,
                    crossAxisMargin: 5.0,
                    hoveringCrossAxisMargin: 3.5,
                    minThumbLength: 200.0,
                  ),
                  child: ScrollConfiguration(
                    behavior: ScrollConfiguration.of(context)
                        .copyWith(scrollbars: false),
                    child: ListView.builder(
                      controller: _controller,
                      itemCount: listNotifier.items.length,
                      itemBuilder: (_, index) {
                        final itemID = listNotifier.items.keys.elementAt(index);
                        return InputTile(
                          listNotifier: listNotifier,
                          selectedID: widget.selectedID,
                          itemID: itemID,
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class InputTile extends ConsumerStatefulWidget {
  const InputTile({
    super.key,
    required this.listNotifier,
    required this.selectedID,
    required this.itemID,
  });

  final ShowListNotifier listNotifier;
  final ValueNotifier<int?> selectedID;
  final int itemID;

  @override
  ConsumerState<InputTile> createState() => _InputTileState();
}

class _InputTileState extends ConsumerState<InputTile> {
  late Future storedFuture;

  @override
  void initState() {
    super.initState();
    storedFuture = widget.listNotifier.items[widget.itemID]!.loadInfo();
  }

  @override
  Widget build(BuildContext context) {
    final listNotifier = ref.watch(showListProvider);
    final l10n = AppLocalizations.of(context);
    final notifier = listNotifier.items[widget.itemID]!;
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: FluentTheme.of(context).resources.cardStrokeColorDefault,
          ),
        ),
      ),
      child: FutureBuilder<void>(
        future: storedFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            // Loading Animation
            return const InputTileShimmer();
          }

          return ValueListenableBuilder<int?>(
            valueListenable: widget.selectedID,
            builder: (context, value, _) {
              return ListTile.selectable(
                selected: widget.selectedID.value == widget.itemID,
                selectionMode: ListTileSelectionMode.single,
                leading: Container(
                  height: 40,
                  alignment: Alignment.center,
                  child: Text(
                    notifier.show is Movie
                        ? '(${l10n.movie})'
                        : '(${l10n.series})',
                  ),
                ),
                title: Text(
                  notifier.show.directory.name,
                  softWrap: false,
                  style: const TextStyle(overflow: TextOverflow.fade),
                ),
                subtitle: Text(
                  notifier.show.directory.path,
                  softWrap: false,
                  style: const TextStyle(overflow: TextOverflow.fade),
                ),
                onPressed: () {
                  if (widget.selectedID.value == null ||
                      widget.selectedID.value != widget.itemID) {
                    widget.selectedID.value = widget.itemID;
                  } else {
                    widget.selectedID.value = null;
                  }
                },
                trailing: Container(
                  height: 40,
                  alignment: Alignment.center,
                  child: Tooltip(
                    message: l10n.remove,
                    child: IconButton(
                      icon: const Icon(FluentIcons.remove),
                      onPressed: () {
                        if (widget.selectedID.value == widget.itemID) {
                          widget.selectedID.value = null;
                        }
                        listNotifier.remove(widget.itemID);
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class InfoPanel extends ConsumerWidget {
  const InfoPanel({super.key, required this.selectedID});

  final ValueNotifier<int?> selectedID;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return ValueListenableBuilder(
      valueListenable: selectedID,
      builder: (context, id, child) {
        if (id == null) {
          return Center(
            child: Text(
              l10n.selectFromList,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          );
        }

        final notifier = ref.read(showListProvider).items[id]!;
        return ProviderScope(
          key: ObjectKey(notifier),
          overrides: [
            currentShowProvider.overrideWith(
              (ref) => notifier,
              disposeNotifier: false,
            ),
          ],
          child: const MainNode(),
        );
      },
    );
  }
}

class MainNode extends ConsumerStatefulWidget {
  const MainNode({super.key});

  @override
  ConsumerState<MainNode> createState() => _MainNodeState();
}

class _MainNodeState extends ConsumerState<MainNode> {
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();
  AiProvider? _identifyingProvider;

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
  }

  Future<void> _folderTitleDialog(
    BuildContext context,
    ShowNotifier notifier, [
    Season? season,
  ]) async {
    await showDialog<bool>(
      context: context,
      builder: (context) =>
          FolderTitleDialog(show: notifier.show, season: season),
    ).then((updated) {
      updated ??= false;
      if (updated) {
        notifier.refresh();
      }
    });
  }

  Future<void> _identifyWithAi(
    ShowNotifier notifier,
    AiProvider provider,
  ) async {
    final l10n = AppLocalizations.of(context);
    final isMovie = notifier.show is Movie;
    setState(() => _identifyingProvider = provider);
    try {
      final identification = switch (provider) {
        AiProvider.gemini => await GeminiFileIdentifier.identify(notifier.show),
        AiProvider.openAi => await OpenAiFileIdentifier.identify(notifier.show),
      };
      if (!mounted) return;
      final review = await showDialog<AiReviewResult>(
        context: context,
        builder: (context) =>
            AiSuggestionsDialog(identification: identification),
      );
      if (review == null || !mounted) return;

      notifier.show.identifiedTitle = review.showTitle.isEmpty
          ? null
          : review.showTitle;
      notifier.show.identifiedYear = review.year.isEmpty ? null : review.year;
      notifier.show.title = review.showTitle.isEmpty
          ? notifier.show.title
          : review.showTitle;
      for (final suggestion in review.suggestions) {
        final video = suggestion.video;
        video.season = suggestion.season;
        video.episode = suggestion.episode;
        video.identifiedEpisodeTitle = suggestion.episodeTitle;
      }

      if (notifier.show is Series) {
        final series = notifier.show as Series;
        final previousSeasons = {
          for (final season in series.seasons) season.number: season,
        };
        final groupedVideos = <int, List<Video>>{};
        for (final video in series.allVideos) {
          final seasonNumber = video.season ?? 1;
          groupedVideos.putIfAbsent(seasonNumber, () => []).add(video);
        }
        final rebuiltSeasons = groupedVideos.keys.toList()..sort();
        series.seasons
          ..clear()
          ..addAll([
            for (final number in rebuiltSeasons)
              Season(
                  number: number,
                  videos: groupedVideos[number]!
                    ..sort((a, b) {
                      final episodeCompare = (a.episode ?? 0).compareTo(
                        b.episode ?? 0,
                      );
                      return episodeCompare != 0
                          ? episodeCompare
                          : compareNatural(a.mainFile.name, b.mainFile.name);
                    }),
                )
                ..folderTitle =
                    previousSeasons[number]?.folderTitle ??
                    'Season ${number.toString().padLeft(2, '0')}',
          ]);
      }

      final aiProfile = _profileForAi(provider, isMovie);
      notifier.updateProfile(aiProfile, preserveTrackSettings: true);
      // Profile preview derives the show title from the original folder or
      // filename. Keep the title the user accepted from the AI instead.
      notifier.show.title = review.showTitle.isEmpty
          ? notifier.show.title
          : review.showTitle;

      final updatedVideos = notifier.show is Movie
          ? [(notifier.show as Movie).video]
          : (notifier.show as Series).allVideos;
      for (final video in updatedVideos) {
        video.identifiedYear = review.year.isEmpty ? null : review.year;
        video.fileTitle = TitleScanner.video(
          notifier.show.title,
          video,
          notifier.profile,
        );
        video.title = video.fileTitle;
      }
      notifier.refresh();
    } on Object catch (error) {
      if (!mounted) return;
      await displayInfoBar(
        context,
        builder: (context, close) => InfoBar(
          title: Text(
            error is StateError
                ? provider == AiProvider.gemini
                      ? l10n.geminiKeyRequired
                      : l10n.openAiKeyRequired
                : l10n.aiSuggestionFailed(error.toString()),
          ),
          severity: InfoBarSeverity.error,
          action: IconButton(
            icon: const Icon(FluentIcons.clear),
            onPressed: close,
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _identifyingProvider = null);
    }
  }

  UserProfile _profileForAi(AiProvider provider, bool isMovie) {
    final providerKey = switch (provider) {
      AiProvider.gemini => 'gemini',
      AiProvider.openAi => 'openAi',
    };
    final mediaType = isMovie ? 'movie' : 'series';
    final profileKey = '${providerKey}_$mediaType';
    final profiles = AppData.profiles.items;
    final existing = profiles.values.where(
      (profile) => profile.aiProvider == profileKey,
    );
    if (existing.isNotEmpty) return existing.first;

    final defaultProfile = profiles[isMovie ? 1 : 2]!;
    final profile = defaultProfile.copyWith(
      name:
          '${provider == AiProvider.gemini ? 'Gemini' : 'OpenAI'} (${isMovie ? 'Movie' : 'Series'})',
      isDefault: false,
      aiProvider: profileKey,
    );
    AppData.profiles.addNew(profile);
    return profile;
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.watch(currentShowProvider);
    final isMovie = notifier.show is Movie;
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        // Folder
        GestureDetector(
          onSecondaryTapUp: (details) async {
            final targetContext = menuAttachKey.currentContext;
            if (targetContext == null) return;

            final box = targetContext.findRenderObject() as RenderBox;
            final position = box.localToGlobal(
              details.localPosition,
              ancestor: Navigator.of(context).context.findRenderObject(),
            );

            await menuController.showFlyout(
              position: position,
              barrierDismissible: true,
              barrierColor: theme.resources.subtleFillColorTransparent,
              dismissWithEsc: true,
              transitionDuration: Duration.zero,
              builder: (context) {
                return MenuFlyout(
                  items: [
                    MenuFlyoutItem(
                      leading: const Icon(FluentIcons.edit),
                      text: Text(l10n.edit),
                      onPressed: () async {
                        Flyout.of(context).close();
                        await _folderTitleDialog(context, notifier);
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: FlyoutTarget(
            controller: menuController,
            key: menuAttachKey,
            child: HyperlinkButton(
              onPressed: () async =>
                  await _folderTitleDialog(context, notifier),
              child: Row(
                children: [
                  const Icon(FluentIcons.folder, size: 14),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text.rich(
                      TextSpan(
                        text: notifier.show.title,
                        style: theme.typography.body,
                      ),
                      softWrap: false,
                      maxLines: 1,
                      overflow: TextOverflow.fade,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 4,
            top: 4,
            bottom: 8,
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final provider in AiProvider.values)
                Button(
                  onPressed: _identifyingProvider != null
                      ? null
                      : () => _identifyWithAi(notifier, provider),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_identifyingProvider == provider)
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: ProgressRing(strokeWidth: 2),
                        )
                      else
                        const Icon(FluentIcons.robot),
                      const SizedBox(width: 8),
                      Text(
                        provider == AiProvider.gemini
                            ? l10n.identifyWithGemini
                            : l10n.identifyWithOpenAi,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        // Nodes
        if (isMovie) ...[
          VideoNode(padding: 0, video: (notifier.show as Movie).video),
        ] else ...[
          for (final season in (notifier.show as Series).seasons)
            SeasonNode(show: notifier.show, season: season),
        ],
      ],
    );
  }
}

class SeasonNode extends ConsumerStatefulWidget {
  const SeasonNode({super.key, required this.show, required this.season});
  final Show show;
  final Season season;

  @override
  ConsumerState<SeasonNode> createState() => _SeasonNodeState();
}

class _SeasonNodeState extends ConsumerState<SeasonNode> {
  late final expandKey =
      '${widget.show.directory.name}${'Season ${widget.season.number.toString().padLeft(2, '0')}'}';
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
  }

  Future<void> _folderTitleDialog(
    BuildContext context,
    ShowNotifier notifier, [
    Season? season,
  ]) async {
    await showDialog<bool>(
      context: context,
      builder: (context) =>
          FolderTitleDialog(show: notifier.show, season: season),
    ).then((updated) {
      updated ??= false;
      if (updated) {
        notifier.refresh();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.watch(currentShowProvider);
    final expand = notifier.expandedNodes.any((value) => value == expandKey);
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);

    return GestureDetector(
      onSecondaryTapUp: (details) async {
        final targetContext = menuAttachKey.currentContext;
        if (targetContext == null) return;

        final box = targetContext.findRenderObject() as RenderBox;
        final position = box.localToGlobal(
          details.localPosition,
          ancestor: Navigator.of(context).context.findRenderObject(),
        );

        await menuController.showFlyout(
          position: position,
          barrierDismissible: true,
          barrierColor: theme.resources.subtleFillColorTransparent,
          dismissWithEsc: true,
          transitionDuration: Duration.zero,
          builder: (context) {
            return MenuFlyout(
              items: [
                MenuFlyoutItem(
                  leading: const Icon(FluentIcons.edit),
                  text: Text(l10n.edit),
                  onPressed: () async {
                    Flyout.of(context).close();
                    await _folderTitleDialog(context, notifier);
                  },
                ),
              ],
            );
          },
        );
      },
      child: CustomExpander(
        initiallyExpanded: expand,
        animationDuration: Duration.zero,
        headerPadding: EdgeInsetsDirectional.zero,
        onStateChanged: (value) {
          if (value) {
            notifier.expandedNodes.add(expandKey);
          } else {
            notifier.expandedNodes.remove(expandKey);
          }
        },
        header: FlyoutTarget(
          controller: menuController,
          key: menuAttachKey,
          child: CustomHyperlinkButton(
            onPressed: () async =>
                await _folderTitleDialog(context, notifier, widget.season),
            child: Row(
              children: [
                const Icon(FluentIcons.folder),
                const SizedBox(width: 8),
                Text.rich(
                  TextSpan(
                    text: widget.season.folderTitle,
                    style: theme.typography.body,
                  ),
                  softWrap: false,
                  maxLines: 1,
                  textAlign: TextAlign.start,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final video in widget.season.videos)
              VideoNode(padding: 16, video: video),
          ],
        ),
      ),
    );
  }
}

// Video Node
class VideoNode extends ConsumerStatefulWidget {
  const VideoNode({super.key, required this.padding, required this.video});

  final double padding;
  final Video video;

  @override
  ConsumerState<VideoNode> createState() => _VideoNodeState();
}

class _VideoNodeState extends ConsumerState<VideoNode> {
  late final videoPadding = widget.padding;
  late final trackPadding = videoPadding + 16;
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();
  final _isDragging = ValueNotifier<bool>(false);

  @override
  void dispose() {
    menuController.dispose();
    _isDragging.dispose();
    super.dispose();
  }

  Future<void> _videoTitleDialog(
    BuildContext context,
    ShowNotifier notifier,
    Video video,
  ) async {
    await showDialog<bool>(
      context: context,
      builder: (context) => VideoTitleDialog(v: video, show: notifier.show),
    ).then((updated) {
      updated ??= false;
      if (updated) {
        for (final chapter in video.embeddedChapters) {
          chapter.include = !video.removeChapters;
        }
        for (final attachment in video.embeddedAttachments) {
          attachment.include = !video.removeAttachments;
        }
        notifier.refresh();
      }
    });
  }

  Future<void> _addFiles(
    ShowNotifier notifier,
    Video video,
    List<String> paths,
  ) async {
    await video.addAudios(paths);
    await video.addSubtitles(paths);
    await video.addChapters(paths);
    await video.addAttachments(paths);

    for (final audio in video.addedAudios) {
      await audio.loadInfo();
    }
    for (final subtitle in video.addedSubtitles) {
      await subtitle.loadInfo();
    }
    notifier.refresh();
  }

  Future<void> _selectAudios(ShowNotifier notifier, Video video) async {
    final xFiles = await openFiles(
      acceptedTypeGroups: [const XTypeGroup(extensions: AppData.audioFormats)],
    );

    if (xFiles.isEmpty) return;

    final paths = xFiles.map((e) => e.path).toList();

    await video.addAudios(paths);
    for (final audio in video.addedAudios) {
      await audio.loadInfo();
    }
    notifier.refresh();
  }

  Future<void> _selectSubtitles(ShowNotifier notifier, Video video) async {
    final xFiles = await openFiles(
      acceptedTypeGroups: [
        const XTypeGroup(extensions: AppData.subtitleFormats),
      ],
    );

    if (xFiles.isEmpty) return;

    final paths = xFiles.map((e) => e.path).toList();

    await video.addSubtitles(paths);
    for (final subtitle in video.addedSubtitles) {
      await subtitle.loadInfo();
    }
    notifier.refresh();
  }

  Future<void> _selectChapters(ShowNotifier notifier, Video video) async {
    final xFiles = await openFiles(
      acceptedTypeGroups: [
        const XTypeGroup(extensions: AppData.chapterFormats),
      ],
    );

    if (xFiles.isEmpty) return;

    final paths = xFiles.map((e) => e.path).toList();

    await video.addChapters(paths);
    notifier.refresh();
  }

  Future<void> _selectAttachments(ShowNotifier notifier, Video video) async {
    final xFiles = await openFiles(
      acceptedTypeGroups: [
        const XTypeGroup(
          extensions: [...AppData.fontFormats, ...AppData.imageFormats],
        ),
      ],
    );

    if (xFiles.isEmpty) return;

    final paths = xFiles.map((e) => e.path).toList();

    await video.addAttachments(paths);
    notifier.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.watch(currentShowProvider);
    final expand = notifier.expandedNodes.any(
      (value) => value == widget.video.mainFile.path,
    );
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);

    return GestureDetector(
      onSecondaryTapUp: (details) async {
        final targetContext = menuAttachKey.currentContext;
        if (targetContext == null) return;

        final box = targetContext.findRenderObject() as RenderBox;
        final position = box.localToGlobal(
          details.localPosition,
          ancestor: Navigator.of(context).context.findRenderObject(),
        );

        await menuController.showFlyout(
          position: position,
          barrierDismissible: true,
          barrierColor: theme.resources.subtleFillColorTransparent,
          dismissWithEsc: true,
          transitionDuration: Duration.zero,
          builder: (context) {
            return MenuFlyout(
              items: [
                if (widget.video.audios.isEmpty)
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.volume3),
                    text: Text(l10n.addAudios),
                    onPressed: () async {
                      Flyout.of(context).close();
                      await _selectAudios(notifier, widget.video);
                    },
                  ),
                if (widget.video.subtitles.isEmpty)
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.cc),
                    text: Text(l10n.addSubtitles),
                    onPressed: () async {
                      Flyout.of(context).close();
                      await _selectSubtitles(notifier, widget.video);
                    },
                  ),
                if (widget.video.chapters.isEmpty)
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.double_bookmark),
                    text: Text(l10n.addChapters),
                    onPressed: () async {
                      Flyout.of(context).close();
                      await _selectChapters(notifier, widget.video);
                    },
                  ),
                if (widget.video.attachments.isEmpty)
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.attach),
                    text: Text(l10n.addAttachments),
                    onPressed: () async {
                      Flyout.of(context).close();
                      await _selectAttachments(notifier, widget.video);
                    },
                  ),
                MenuFlyoutItem(
                  leading: const Icon(FluentIcons.edit),
                  text: Text(l10n.edit),
                  onPressed: () async {
                    Flyout.of(context).close();
                    await _videoTitleDialog(context, notifier, widget.video);
                  },
                ),
                MenuFlyoutSubItem(
                  leading: const Icon(FluentIcons.toggle_right),
                  text: Text(l10n.flags),
                  items: (context) {
                    return [
                      for (final flagEntry in widget.video.flags.entries)
                        MenuFlyoutItem(
                          leading: Icon(
                            flagEntry.value.iconData,
                            color: flagEntry.value.value
                                ? theme.accentColor.defaultBrushFor(
                                    theme.brightness,
                                  )
                                : theme.inactiveColor,
                          ),
                          text: Text(flagEntry.value.name),
                          onPressed: () {
                            Flyout.maybeOf(
                              Flyout.of(context).rootFlyout.currentContext!,
                            )?.close();
                            flagEntry.value.value = !flagEntry.value.value;
                            notifier.refresh();
                          },
                        ),
                    ];
                  },
                ),
                if (widget.video.embeddedChapters.isNotEmpty ||
                    widget.video.embeddedAttachments.isNotEmpty) ...[
                  const MenuFlyoutSeparator(),
                  if (widget.video.embeddedChapters.isNotEmpty)
                    MenuFlyoutItem(
                      leading: Icon(
                        mt.Icons.label_off_rounded,
                        color: widget.video.removeChapters
                            ? theme.accentColor.defaultBrushFor(
                                theme.brightness,
                              )
                            : theme.inactiveColor,
                      ),
                      text: Text(l10n.removeChapters),
                      onPressed: () {
                        Flyout.maybeOf(
                          Flyout.of(context).rootFlyout.currentContext!,
                        )?.close();
                        widget.video.removeChapters =
                            !widget.video.removeChapters;
                        for (final chapter in widget.video.embeddedChapters) {
                          chapter.include = !widget.video.removeChapters;
                        }
                        notifier.refresh();
                      },
                    ),
                  if (widget.video.embeddedAttachments.isNotEmpty)
                    MenuFlyoutItem(
                      leading: Icon(
                        mt.Icons.link_off_rounded,
                        color: widget.video.removeAttachments
                            ? theme.accentColor.defaultBrushFor(
                                theme.brightness,
                              )
                            : theme.inactiveColor,
                      ),
                      text: Text(l10n.removeAttachments),
                      onPressed: () {
                        Flyout.maybeOf(
                          Flyout.of(context).rootFlyout.currentContext!,
                        )?.close();
                        widget.video.removeAttachments =
                            !widget.video.removeAttachments;
                        for (final attachment
                            in widget.video.embeddedAttachments) {
                          attachment.include = !widget.video.removeAttachments;
                        }
                        notifier.refresh();
                      },
                    ),
                ],
              ],
            );
          },
        );
      },
      child: DropTarget(
        onDragEntered: (detail) => _isDragging.value = true,
        onDragExited: (detail) => _isDragging.value = false,
        onDragDone: (xfile) async {
          final paths = xfile.files.map((e) => e.path).toList();
          await _addFiles(notifier, widget.video, paths);
        },
        child: ValueListenableBuilder(
          valueListenable: _isDragging,
          builder: (context, dragging, child) {
            return Container(
              decoration: ShapeDecoration(
                color: dragging
                    ? theme.resources.textFillColorDisabled.withValues(
                        alpha: 0.15,
                      )
                    : null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
              child: CustomExpander(
                initiallyExpanded: expand,
                animationDuration: Duration.zero,
                headerPadding: EdgeInsetsDirectional.only(start: videoPadding),
                onStateChanged: (value) {
                  if (value) {
                    notifier.expandedNodes.add(widget.video.mainFile.path);
                  } else {
                    notifier.expandedNodes.remove(widget.video.mainFile.path);
                  }
                },
                header: FlyoutTarget(
                  controller: menuController,
                  key: menuAttachKey,
                  child: CustomHyperlinkButton(
                    onPressed: () async => await _videoTitleDialog(
                      context,
                      notifier,
                      widget.video,
                    ),
                    child: Row(
                      children: [
                        const Icon(FluentIcons.my_movies_t_v),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text.rich(
                            TextSpan(
                              text:
                                  '${widget.video.fileTitle}.${widget.video.mainFile.extension}',
                              style: theme.typography.body,
                            ),
                            textAlign: TextAlign.start,
                            softWrap: false,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                contentPadding: EdgeInsets.zero,
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Audio Nodes
                    if (widget.video.audios.isNotEmpty)
                      AudioNodes(
                        trackPadding: trackPadding,
                        video: widget.video,
                      ),
                    // Subtitle Nodes
                    if (widget.video.subtitles.isNotEmpty)
                      SubtitleNodes(
                        trackPadding: trackPadding,
                        video: widget.video,
                      ),
                    if (widget.video.chapters.isNotEmpty)
                      // Chapter Nodes
                      ChapterNodes(
                        trackPadding: trackPadding,
                        video: widget.video,
                      ),
                    if (widget.video.attachments.isNotEmpty)
                      // Attachment Nodes
                      AttachmentNodes(
                        trackPadding: trackPadding,
                        video: widget.video,
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
