import 'package:fluent_ui/fluent_ui.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_data.dart';
import '../../models/models.dart';
import '../../utilities/utilities.dart';
import 'home_screen_dialogs.dart';

class AudioNodes extends ConsumerStatefulWidget {
  const AudioNodes({
    super.key,
    required this.trackPadding,
    required this.video,
  });
  final double trackPadding;
  final Video video;

  @override
  ConsumerState<AudioNodes> createState() => _AudioNodesState();
}

class _AudioNodesState extends ConsumerState<AudioNodes> {
  late final expandKey = '${widget.video.mainFile.path}Audios';
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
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
                  leading: const Icon(FluentIcons.volume3),
                  text: Text(l10n.addAudios),
                  onPressed: () async {
                    Flyout.of(context).close();
                    await _selectAudios(notifier, widget.video);
                  },
                ),
                if (widget.video.addedAudios.isNotEmpty) ...[
                  const MenuFlyoutSeparator(),
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.delete),
                    text: Text(l10n.removeAll),
                    onPressed: () {
                      Flyout.of(context).close();
                      widget.video.addedAudios.clear();
                      notifier.refresh();
                    },
                  ),
                ],
              ],
            );
          },
        );
      },
      child: CustomExpander(
        initiallyExpanded: expand,
        animationDuration: Duration.zero,
        headerPadding: EdgeInsetsDirectional.only(start: widget.trackPadding),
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
          child: Row(
            children: [
              Icon(
                FluentIcons.volume3,
                color: theme.accentColor.defaultBrushFor(theme.brightness),
                size: 16,
              ),
              const SizedBox(width: 8),
              Text.rich(
                TextSpan(text: l10n.audios, style: theme.typography.body),
                softWrap: false,
                maxLines: 1,
                overflow: TextOverflow.fade,
              ),
            ],
          ),
        ),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final audio in widget.video.audios)
              TrackNode(
                trackPadding: widget.trackPadding,
                video: widget.video,
                type: l10n.audio,
                track: audio,
              ),
          ],
        ),
      ),
    );
  }
}

class SubtitleNodes extends ConsumerStatefulWidget {
  const SubtitleNodes({
    super.key,
    required this.trackPadding,
    required this.video,
  });
  final double trackPadding;
  final Video video;

  @override
  ConsumerState<SubtitleNodes> createState() => _SubtitleNodesState();
}

class _SubtitleNodesState extends ConsumerState<SubtitleNodes> {
  late final expandKey = '${widget.video.mainFile.path}Subtitles';
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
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
                  leading: const Icon(FluentIcons.cc),
                  text: Text(l10n.addSubtitles),
                  onPressed: () async {
                    Flyout.of(context).close();
                    await _selectSubtitles(notifier, widget.video);
                  },
                ),
                if (widget.video.addedSubtitles.isNotEmpty) ...[
                  const MenuFlyoutSeparator(),
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.delete),
                    text: Text(l10n.removeAll),
                    onPressed: () {
                      Flyout.of(context).close();
                      widget.video.addedSubtitles.clear();
                      notifier.refresh();
                    },
                  ),
                ],
              ],
            );
          },
        );
      },
      child: CustomExpander(
        initiallyExpanded: expand,
        animationDuration: Duration.zero,
        headerPadding: EdgeInsetsDirectional.only(start: widget.trackPadding),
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
          child: Row(
            children: [
              Icon(
                FluentIcons.cc,
                color: theme.accentColor.defaultBrushFor(theme.brightness),
                size: 16,
              ),
              const SizedBox(width: 8),
              Text.rich(
                TextSpan(text: l10n.subtitles, style: theme.typography.body),
                softWrap: false,
                maxLines: 1,
                overflow: TextOverflow.fade,
              ),
            ],
          ),
        ),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final subtitle in widget.video.subtitles)
              TrackNode(
                trackPadding: widget.trackPadding,
                video: widget.video,
                type: l10n.subtitle,
                track: subtitle,
              ),
          ],
        ),
      ),
    );
  }
}

class ChapterNodes extends ConsumerStatefulWidget {
  const ChapterNodes({
    super.key,
    required this.trackPadding,
    required this.video,
  });
  final double trackPadding;
  final Video video;

  @override
  ConsumerState<ChapterNodes> createState() => _ChapterNodesState();
}

class _ChapterNodesState extends ConsumerState<ChapterNodes> {
  late final expandKey = '${widget.video.mainFile.path}Chapters';
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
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
                  leading: const Icon(FluentIcons.double_bookmark),
                  text: Text(l10n.addChapters),
                  onPressed: () async {
                    Flyout.of(context).close();
                    await _selectChapters(notifier, widget.video);
                  },
                ),
                if (widget.video.addedChapters.isNotEmpty) ...[
                  const MenuFlyoutSeparator(),
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.delete),
                    text: Text(l10n.removeAll),
                    onPressed: () {
                      Flyout.of(context).close();
                      widget.video.addedChapters.clear();
                      notifier.refresh();
                    },
                  ),
                ],
              ],
            );
          },
        );
      },
      child: CustomExpander(
        initiallyExpanded: expand,
        animationDuration: Duration.zero,
        headerPadding: EdgeInsetsDirectional.only(start: widget.trackPadding),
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
          child: Row(
            children: [
              Icon(
                FluentIcons.double_bookmark,
                color: theme.accentColor.defaultBrushFor(theme.brightness),
                size: 16,
              ),
              const SizedBox(width: 8),
              Text.rich(
                TextSpan(text: l10n.chapters, style: theme.typography.body),
                softWrap: false,
                maxLines: 1,
                overflow: TextOverflow.fade,
              ),
            ],
          ),
        ),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final chapter in widget.video.chapters)
              ExtraNode(
                trackPadding: widget.trackPadding,
                video: widget.video,
                type: l10n.chapter,
                extra: chapter,
              ),
          ],
        ),
      ),
    );
  }
}

class AttachmentNodes extends ConsumerStatefulWidget {
  const AttachmentNodes({
    super.key,
    required this.trackPadding,
    required this.video,
  });
  final double trackPadding;
  final Video video;

  @override
  ConsumerState<AttachmentNodes> createState() => _AttachmentNodesState();
}

class _AttachmentNodesState extends ConsumerState<AttachmentNodes> {
  late final expandKey = '${widget.video.mainFile.path}Attachments';
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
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
                  leading: const Icon(FluentIcons.double_bookmark),
                  text: Text(l10n.addAttachments),
                  onPressed: () async {
                    Flyout.of(context).close();
                    await _selectAttachments(notifier, widget.video);
                  },
                ),
                if (widget.video.addedAttachments.isNotEmpty) ...[
                  const MenuFlyoutSeparator(),
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.attach),
                    text: Text(l10n.removeAll),
                    onPressed: () {
                      Flyout.of(context).close();
                      widget.video.addedAttachments.clear();
                      notifier.refresh();
                    },
                  ),
                ],
              ],
            );
          },
        );
      },
      child: CustomExpander(
        initiallyExpanded: expand,
        animationDuration: Duration.zero,
        headerPadding: EdgeInsetsDirectional.only(start: widget.trackPadding),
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
          child: Row(
            children: [
              Icon(
                FluentIcons.attach,
                color: theme.accentColor.defaultBrushFor(theme.brightness),
                size: 16,
              ),
              const SizedBox(width: 8),
              Text.rich(
                TextSpan(text: l10n.attachments, style: theme.typography.body),
                softWrap: false,
                maxLines: 1,
                overflow: TextOverflow.fade,
              ),
            ],
          ),
        ),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final attachment in widget.video.attachments)
              ExtraNode(
                trackPadding: widget.trackPadding,
                video: widget.video,
                type: l10n.attachment,
                extra: attachment,
              ),
          ],
        ),
      ),
    );
  }
}

// For Audios and Subtitles
class TrackNode extends ConsumerStatefulWidget {
  const TrackNode({
    super.key,
    required this.trackPadding,
    required this.video,
    required this.type,
    required this.track,
  });

  final double trackPadding;
  final Video video;
  final String type;
  final TrackProperties track;

  @override
  ConsumerState<TrackNode> createState() => _TrackNodeState();
}

class _TrackNodeState extends ConsumerState<TrackNode> {
  late final itemPadding = widget.trackPadding + 32;
  late final embedded = widget.track is EmbeddedTrack;
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
  }

  Future<void> _trackDialog(
    BuildContext context,
    ShowNotifier notifier,
    String type,
    TrackProperties track,
  ) async {
    await showDialog<bool>(
      context: context,
      builder: (context) => TrackDialog(trackType: type, track: track),
    ).then((updated) {
      updated ??= false;
      if (updated) {
        notifier.sortTracks();
        notifier.refresh();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.watch(currentShowProvider);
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
                  leading: Icon(
                    embedded ? FluentIcons.link : FluentIcons.add_link,
                    color: widget.track.include
                        ? theme.accentColor.defaultBrushFor(theme.brightness)
                        : theme.inactiveColor,
                  ),
                  text: Text(l10n.include),
                  onPressed: () {
                    Flyout.of(context).close();
                    widget.track.update(include: !widget.track.include);
                    notifier.refresh();
                  },
                ),
                MenuFlyoutItem(
                  leading: const Icon(FluentIcons.edit),
                  text: Text(l10n.edit),
                  onPressed: () async {
                    Flyout.of(context).close();
                    await _trackDialog(
                      context,
                      notifier,
                      widget.type,
                      widget.track,
                    );
                  },
                ),
                MenuFlyoutSubItem(
                  leading: const Icon(FluentIcons.toggle_right),
                  text: Text(l10n.flags),
                  items: (context) {
                    return [
                      for (final flagEntry in widget.track.flags.entries)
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
                if (!embedded) ...[
                  const MenuFlyoutSeparator(),
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.delete),
                    text: Text(l10n.remove),
                    onPressed: () {
                      Flyout.of(context).close();
                      if (widget.type == l10n.audio) {
                        widget.video.removeAudio(
                          (widget.track as AddedTrack).file.path,
                        );
                      }
                      if (widget.type == l10n.subtitle) {
                        widget.video.removeSubtitle(
                          (widget.track as AddedTrack).file.path,
                        );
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
      child: FlyoutTarget(
        controller: menuController,
        key: menuAttachKey,
        child: SizedBox(
          height: 30,
          child: CustomHyperlinkButton(
            onPressed: () async => await _trackDialog(
              context,
              notifier,
              widget.type,
              widget.track,
            ),
            style: theme.buttonTheme.hyperlinkButtonStyle?.copyWith(
              backgroundColor: !embedded
                  ? WidgetStateProperty.resolveWith((states) {
                      return ButtonThemeData.uncheckedInputColor(
                        theme,
                        (states.isPressed || states.isNone)
                            ? {WidgetState.hovered}
                            : states.isHovered
                            ? {WidgetState.pressed}
                            : states,
                        transparentWhenNone: true,
                      );
                    })
                  : null,
            ),
            child: Padding(
              padding: EdgeInsets.only(left: itemPadding),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Icon(
                    embedded ? FluentIcons.link : FluentIcons.add_link,
                    color: widget.track.include
                        ? theme.accentColor.defaultBrushFor(theme.brightness)
                        : theme.inactiveColor,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.fromLTRB(1, 0, 1, 2),
                    alignment: Alignment.center,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: widget.track.flags['default']!.value
                            ? theme.accentColor.defaultBrushFor(
                                theme.brightness,
                              )
                            : theme.inactiveColor,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      widget.track.language.name,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: widget.track.flags['default']!.value
                            ? theme.accentColor.defaultBrushFor(
                                theme.brightness,
                              )
                            : theme.inactiveColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text.rich(
                      TextSpan(
                        text: embedded
                            ? (widget.track as EmbeddedTrack).uid
                            : (widget.track as AddedTrack).file.name,
                        style: theme.typography.caption,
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
      ),
    );
  }
}

// For Chapters and Attachments
class ExtraNode extends ConsumerStatefulWidget {
  const ExtraNode({
    super.key,
    required this.trackPadding,
    required this.video,
    required this.type,
    required this.extra,
  });
  final double trackPadding;
  final Video video;
  final String type;
  final TrackProperties extra;
  @override
  ConsumerState<ExtraNode> createState() => _ExtraNodeState();
}

class _ExtraNodeState extends ConsumerState<ExtraNode> {
  late final itemPadding = widget.trackPadding + 32;
  late final bool embedded = widget.extra is EmbeddedTrack;
  final menuController = FlyoutController();
  final menuAttachKey = GlobalKey();

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
  }

  Future<void> _extraDialog(
    BuildContext context,
    ShowNotifier notifier,
    String type,
    TrackProperties extra,
  ) async {
    await showDialog<bool>(
      context: context,
      builder: (context) => ExtraDialog(trackType: type, track: extra),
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
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final isChapter = widget.type == l10n.chapter;

    String displayName = '';
    if (isChapter && embedded) {
      final embedChap = widget.extra as EmbeddedTrack;
      displayName =
          '${embedChap.uid} (${l10n.entries}: ${(embedChap.info as MenuInfo).chapters.length})';
    } else if (!isChapter && embedded) {
      final embedAttach = widget.extra as EmbeddedTrack;
      displayName =
          '${embedAttach.uid} (${(embedAttach.info as AttachmentInfo).name})';
    } else {
      final addExtra = widget.extra as AddedTrack;
      displayName = addExtra.file.name;
    }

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
                if (!embedded) ...[
                  MenuFlyoutItem(
                    leading: Icon(
                      FluentIcons.add_link,
                      color: widget.extra.include
                          ? theme.accentColor.defaultBrushFor(theme.brightness)
                          : theme.inactiveColor,
                    ),
                    text: Text(l10n.include),
                    onPressed: () {
                      Flyout.of(context).close();
                      widget.extra.update(include: !widget.extra.include);
                      notifier.refresh();
                    },
                  ),
                ],
                MenuFlyoutItem(
                  leading: const Icon(FluentIcons.edit),
                  text: Text(l10n.edit),
                  onPressed: () async {
                    Flyout.of(context).close();
                    await _extraDialog(
                      context,
                      notifier,
                      widget.type,
                      widget.extra,
                    );
                  },
                ),
                if (!embedded) ...[
                  const MenuFlyoutSeparator(),
                  MenuFlyoutItem(
                    leading: const Icon(FluentIcons.delete),
                    text: Text(l10n.remove),
                    onPressed: () {
                      Flyout.of(context).close();
                      if (widget.type == l10n.chapter) {
                        widget.video.removeChapter(
                          (widget.extra as AddedTrack).file.path,
                        );
                      }
                      if (widget.type == l10n.attachment) {
                        widget.video.removeAttachment(
                          (widget.extra as AddedTrack).file.path,
                        );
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
      child: FlyoutTarget(
        controller: menuController,
        key: menuAttachKey,
        child: SizedBox(
          height: 30,
          child: CustomHyperlinkButton(
            onPressed: () async => await _extraDialog(
              context,
              notifier,
              widget.type,
              widget.extra,
            ),
            style: theme.buttonTheme.hyperlinkButtonStyle?.copyWith(
              backgroundColor: !embedded
                  ? WidgetStateProperty.resolveWith((states) {
                      return ButtonThemeData.uncheckedInputColor(
                        theme,
                        (states.isPressed || states.isNone)
                            ? {WidgetState.hovered}
                            : states.isHovered
                            ? {WidgetState.pressed}
                            : states,
                        transparentWhenNone: true,
                      );
                    })
                  : null,
            ),
            child: Padding(
              padding: EdgeInsets.only(left: itemPadding),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Icon(
                    embedded ? FluentIcons.link : FluentIcons.add_link,
                    color: widget.extra.include
                        ? theme.accentColor.defaultBrushFor(theme.brightness)
                        : theme.inactiveColor,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text.rich(
                      TextSpan(
                        text: displayName,
                        style: theme.typography.caption,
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
      ),
    );
  }
}
