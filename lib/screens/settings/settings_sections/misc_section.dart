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
          children: [
            const AiProviderSettingsTile(provider: AiProvider.gemini),
            const AiProviderSettingsTile(provider: AiProvider.openAi),
            const ToolsTile(),
            AboutTile(),
          ],
        ),
      ),
    );
  }
}

class AiProviderSettingsTile extends StatefulWidget {
  const AiProviderSettingsTile({super.key, required this.provider});

  final AiProvider provider;

  @override
  State<AiProviderSettingsTile> createState() => _AiProviderSettingsTileState();
}

class _AiProviderSettingsTileState extends State<AiProviderSettingsTile> {
  final _controller = TextEditingController();
  bool _loading = true;
  bool _saving = false;
  bool _hasKey = false;
  bool _showKey = false;

  @override
  void initState() {
    super.initState();
    _readKey().then((key) {
      if (!mounted) return;
      _controller.text = key ?? '';
      setState(() {
        _hasKey = key?.isNotEmpty == true;
        _loading = false;
      });
    });
  }

  Future<String?> _readKey() => switch (widget.provider) {
    AiProvider.gemini => GeminiFileIdentifier.readApiKey(),
    AiProvider.openAi => OpenAiFileIdentifier.readApiKey(),
  };

  Future<void> _saveKey(String value) => switch (widget.provider) {
    AiProvider.gemini => GeminiFileIdentifier.saveApiKey(value),
    AiProvider.openAi => OpenAiFileIdentifier.saveApiKey(value),
  };

  Future<void> _clearKey() => switch (widget.provider) {
    AiProvider.gemini => GeminiFileIdentifier.clearApiKey(),
    AiProvider.openAi => OpenAiFileIdentifier.clearApiKey(),
  };

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await _saveKey(_controller.text);
      if (!mounted) return;
      setState(() {
        _hasKey = _controller.text.trim().isNotEmpty;
        _saving = false;
      });
      await displayInfoBar(
        context,
        builder: (context, close) => InfoBar(
          title: Text(
            _hasKey
                ? AppLocalizations.of(context).apiKeySaved
                : AppLocalizations.of(context).apiKeyRemoved,
          ),
          severity: InfoBarSeverity.success,
          action: IconButton(
            icon: const Icon(FluentIcons.clear),
            onPressed: close,
          ),
        ),
      );
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      await displayInfoBar(
        context,
        builder: (context, close) => InfoBar(
          title: Text(error.toString()),
          severity: InfoBarSeverity.error,
          action: IconButton(
            icon: const Icon(FluentIcons.clear),
            onPressed: close,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isGemini = widget.provider == AiProvider.gemini;
    return Expander(
      leading: const Icon(FluentIcons.robot),
      header: Text(
        isGemini ? l10n.geminiSettingsTitle : l10n.openAiSettingsTitle,
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isGemini
                ? l10n.geminiSettingsDescription
                : l10n.openAiSettingsDescription,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextBox(
                  controller: _controller,
                  enabled: !_loading && !_saving,
                  obscureText: !_showKey,
                  placeholder: isGemini
                      ? l10n.geminiApiKeyLabel
                      : l10n.openAiApiKeyLabel,
                  suffix: IconButton(
                    icon: Icon(
                      _showKey ? FluentIcons.hide : FluentIcons.red_eye,
                    ),
                    onPressed: () => setState(() => _showKey = !_showKey),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Button(
                onPressed: _loading || _saving ? null : _save,
                child: _saving || _loading
                    ? const ProgressRing(strokeWidth: 2)
                    : Text(l10n.saveApiKey),
              ),
              if (_hasKey) ...[
                const SizedBox(width: 8),
                Button(
                  onPressed: _saving
                      ? null
                      : () {
                          _controller.clear();
                          _clearAndNotify();
                        },
                  child: Text(l10n.clearApiKey),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          HyperlinkButton(
            onPressed: () async {
              final uri = Uri.parse(
                isGemini
                    ? 'https://aistudio.google.com/apikey'
                    : 'https://platform.openai.com/api-keys',
              );
              if (await canLaunchUrl(uri)) await launchUrl(uri);
            },
            child: Text(isGemini ? l10n.getGeminiApiKey : l10n.getOpenAiApiKey),
          ),
        ],
      ),
    );
  }

  Future<void> _clearAndNotify() async {
    setState(() => _saving = true);
    try {
      await _clearKey();
      if (!mounted) return;
      setState(() {
        _hasKey = false;
        _saving = false;
      });
      await displayInfoBar(
        context,
        builder: (context, close) => InfoBar(
          title: Text(AppLocalizations.of(context).apiKeyRemoved),
          severity: InfoBarSeverity.success,
          action: IconButton(
            icon: const Icon(FluentIcons.clear),
            onPressed: close,
          ),
        ),
      );
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      await displayInfoBar(
        context,
        builder: (context, close) => InfoBar(
          title: Text(error.toString()),
          severity: InfoBarSeverity.error,
          action: IconButton(
            icon: const Icon(FluentIcons.clear),
            onPressed: close,
          ),
        ),
      );
    }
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
