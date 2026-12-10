import 'package:flutter/gestures.dart';
import 'package:fluent_ui/fluent_ui.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:file_selector/file_selector.dart';

import '../../../data/app_data.dart';
import '../../../models/models.dart';
import '../../../services/app_services.dart';
import '../../../utilities/utilities.dart';
import '../settings_screen_dialogs.dart';

class MiscSection extends ConsumerWidget {
  const MiscSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return InfoLabel(
      label: l10n.misc,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [const ToolsTile(), AboutTile()],
        ),
      ),
    );
  }
}

class ToolsTile extends ConsumerWidget {
  const ToolsTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);

    return Expander(
      leading: const Icon(FluentIcons.packages),
      header: Text(l10n.tools),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: '${l10n.toolLocation('MediaInfo')}: ',
              children: [
                TextSpan(
                  text: '[${l10n.download}]',
                  style: theme.typography.bodyStrong?.copyWith(
                    color: theme.accentColor.defaultBrushFor(theme.brightness),
                    fontSize: 12,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () async {
                      const url = AppData.mediainfoURL;
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launchUrl(Uri.parse(url));
                      }
                    },
                ),
              ],
            ),
          ),
          Consumer(
            builder: (context, ref, child) {
              final value = ref.watch(
                appSettingsProvider.select(
                  (settings) => settings.mediaInfoPath,
                ),
              );
              return Row(
                children: [
                  Flexible(
                    child: TextBox(
                      readOnly: true,
                      controller: TextEditingController(text: value),
                      prefix: Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Tooltip(
                          message: AppData.mediaInfoLoaded
                              ? l10n.toolFound('MediaInfo')
                              : l10n.toolNotFound('MediaInfo'),
                          child: Icon(
                            AppData.mediaInfoLoaded
                                ? FluentIcons.check_mark
                                : FluentIcons.warning,
                          ),
                        ),
                      ),
                      suffix: Tooltip(
                        message: MetadataScanner.active
                            ? l10n.toolCannotChange('MediaInfo')
                            : l10n.toolBrowse('MediaInfo'),
                        child: IconButton(
                          icon: const Icon(FluentIcons.open_folder_horizontal),
                          onPressed: MetadataScanner.active
                              ? null
                              : () async {
                                  await openFile(
                                    initialDirectory: File(value).parent.path,
                                    acceptedTypeGroups: [
                                      const XTypeGroup(
                                        label: 'MediaInfo',
                                        extensions: ['dll'],
                                      ),
                                    ],
                                  ).then((file) async {
                                    if (file != null && context.mounted) {
                                      await ref
                                          .read(appSettingsProvider)
                                          .updateMediaInfoPath(file.path);
                                    }
                                  });
                                },
                        ),
                      ),
                    ),
                  ),
                  Tooltip(
                    message: l10n.resetAndUseDefault,
                    child: IconButton(
                      icon: const Icon(FluentIcons.reset),
                      onPressed: () async {
                        await ref
                            .read(appSettingsProvider)
                            .updateMediaInfoPath(AppData.defaultMediaInfoPath);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
          Text.rich(
            TextSpan(
              text: '${l10n.toolLocation('MKVMerge')}: ',
              children: [
                TextSpan(
                  text: '[${l10n.download}]',
                  style: theme.typography.bodyStrong?.copyWith(
                    color: theme.accentColor.defaultBrushFor(theme.brightness),
                    fontSize: 12,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () async {
                      const url = AppData.mkvmergeURL;
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launchUrl(Uri.parse(url));
                      }
                    },
                ),
              ],
            ),
          ),
          Consumer(
            builder: (context, ref, child) {
              final value = ref.watch(
                appSettingsProvider.select((settings) => settings.mkvMergePath),
              );
              return Row(
                children: [
                  Flexible(
                    child: TextBox(
                      readOnly: true,
                      controller: TextEditingController(text: value),
                      prefix: Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Tooltip(
                          message: AppData.mkvMergeLoaded
                              ? l10n.toolFound('MKVMerge')
                              : l10n.toolNotFound('MKVMerge'),
                          child: Icon(
                            AppData.mkvMergeLoaded
                                ? FluentIcons.check_mark
                                : FluentIcons.warning,
                          ),
                        ),
                      ),
                      suffix: Tooltip(
                        message: ShowMerger.active
                            ? l10n.toolCannotChange('MKVMerge')
                            : l10n.toolBrowse('MKVMerge'),
                        child: IconButton(
                          icon: const Icon(FluentIcons.open_folder_horizontal),
                          onPressed: ShowMerger.active
                              ? null
                              : () async {
                                  await openFile(
                                    initialDirectory: File(value).parent.path,
                                    acceptedTypeGroups: [
                                      const XTypeGroup(
                                        label: 'mkvmerge',
                                        extensions: ['exe'],
                                      ),
                                    ],
                                  ).then((file) async {
                                    if (file != null && context.mounted) {
                                      await ref
                                          .read(appSettingsProvider)
                                          .updateMkvMergePath(file.path);
                                    }
                                  });
                                },
                        ),
                      ),
                    ),
                  ),
                  Tooltip(
                    message: l10n.resetAndUseDefault,
                    child: IconButton(
                      icon: const Icon(FluentIcons.reset),
                      onPressed: () async {
                        await ref
                            .read(appSettingsProvider)
                            .updateMkvMergePath(AppData.defaultMKVMergePath);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class AboutTile extends StatelessWidget {
  AboutTile({super.key});

  final isCheckingUpdate = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);
    return Expander(
      leading: const Icon(FluentIcons.info),
      header: Text(l10n.about),
      trailing: ValueListenableBuilder<bool>(
        valueListenable: isCheckingUpdate,
        builder: (context, isChecking, child) {
          return Button(
            onPressed: !isChecking
                ? () async {
                    try {
                      isCheckingUpdate.value = true;
                      final appUpdate = await Utilities.checkVersion();
                      if (appUpdate != null) {
                        if (appUpdate.isOutdated ||
                            appUpdate.isModifiersOutdated ||
                            appUpdate.isPatternsOutdated) {
                          if (!context.mounted) return;
                          final wantDownload = await showDialog<bool>(
                            context: context,
                            builder: (context) => NewUpdateDialog(appUpdate),
                          );
                          if (wantDownload ?? false) {
                            if (appUpdate.isOutdated) {
                              final url = Uri.parse(appUpdate.info['html_url']);
                              if (await canLaunchUrl(url)) await launchUrl(url);
                            }
                            if (appUpdate.isModifiersOutdated) {
                              AppData.profiles.updateDefaultModifiers(
                                appUpdate.modifiersInfo,
                              );
                              if (!context.mounted) return;
                              await displayInfoBar(
                                context,
                                builder: (context, close) {
                                  return InfoBar(
                                    title: Text(l10n.modifiersUpdated),
                                    action: IconButton(
                                      icon: const Icon(FluentIcons.clear),
                                      onPressed: close,
                                    ),
                                    severity: InfoBarSeverity.success,
                                  );
                                },
                              );
                            }
                            if (appUpdate.isPatternsOutdated) {
                              AppData.appSettings.updateScanningPatterns(
                                ScanningPatterns.fromJson(
                                  jsonDecode(appUpdate.patternsInfo)
                                      as Map<String, dynamic>,
                                ),
                              );
                              if (!context.mounted) return;
                              await displayInfoBar(
                                context,
                                builder: (context, close) {
                                  return InfoBar(
                                    title: Text(l10n.patternsUpdated),
                                    action: IconButton(
                                      icon: const Icon(FluentIcons.clear),
                                      onPressed: close,
                                    ),
                                    severity: InfoBarSeverity.success,
                                  );
                                },
                              );
                            }
                          }
                        } else {
                          if (!context.mounted) return;
                          await displayInfoBar(
                            context,
                            builder: (context, close) {
                              return InfoBar(
                                title: Text(l10n.youAreUsingLatestVersion),
                                action: IconButton(
                                  icon: const Icon(FluentIcons.clear),
                                  onPressed: close,
                                ),
                                severity: InfoBarSeverity.info,
                              );
                            },
                          );
                        }
                      }
                    } catch (e) {
                      debugPrint(e.toString());
                    }
                    isCheckingUpdate.value = false;
                  }
                : null,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...[
                  if (isChecking)
                    SizedBox(
                      height: theme.iconTheme.size,
                      width: theme.iconTheme.size,
                      child: const ProgressRing(),
                    )
                  else
                    const Icon(FluentIcons.history),
                ],
                const SizedBox(width: 8),
                Text(l10n.checkUpdate),
              ],
            ),
          );
        },
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text.rich(
            TextSpan(
              text: '${l10n.appName}: ',
              children: [
                TextSpan(
                  text: AppData.appInfo.appName,
                  style: theme.typography.body,
                ),
              ],
            ),
            style: theme.typography.bodyStrong,
          ),
          Text.rich(
            TextSpan(
              text: '${l10n.version}: ',
              children: [
                TextSpan(
                  text: AppData.appInfo.version,
                  style: theme.typography.body,
                ),
              ],
            ),
            style: theme.typography.bodyStrong,
          ),
          Text.rich(
            TextSpan(
              text: '${l10n.build}: ',
              children: [
                TextSpan(
                  text: AppData.appInfo.buildNumber.toString(),
                  style: theme.typography.body,
                ),
              ],
            ),
            style: theme.typography.bodyStrong,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('GitHub: ', style: theme.typography.bodyStrong),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () async {
                    const url = AppData.projectURL;
                    if (await canLaunchUrl(Uri.parse(url))) {
                      await launchUrl(Uri.parse(url));
                    }
                  },
                  child: Image.asset('assets/icons/mkv_profile.png', width: 64),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0),
            child: Divider(),
          ),
          Text(l10n.appDescription, style: theme.typography.body),
        ],
      ),
    );
  }
}
