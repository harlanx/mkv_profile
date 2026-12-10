import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart' as mt;
import 'package:fluent_ui/fluent_ui.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:tuple/tuple.dart';

import '../../../data/app_data.dart';
import '../../../utilities/utilities.dart';

class PersonalizationSection extends ConsumerWidget {
  const PersonalizationSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);

    return InfoLabel(
      label: l10n.personalization,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(FluentIcons.globe),
                  const SizedBox(width: 6),
                  Text(l10n.language, style: theme.typography.body),
                  const Spacer(),
                  Consumer(
                    builder: (context, ref, child) {
                      final value = ref.watch(
                        appSettingsProvider.select(
                          (settings) => settings.locale,
                        ),
                      );
                      return ComboBox<Locale>(
                        value: value,
                        items: [
                          for (var locale in AppLocalizations.supportedLocales)
                            ComboBoxItem(
                              value: locale,
                              child: RichText(
                                text: TextSpan(
                                  text: locale.flagEmoji,
                                  style: theme.typography.body?.copyWith(
                                    fontFamily: 'NotoColorEmojiWindows',
                                  ),
                                  children: [
                                    TextSpan(
                                      text: ' ${locale.name}',
                                      style: theme.typography.bodyStrong,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            ref.read(appSettingsProvider).setLocale(value);
                          }
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            Consumer(
              builder: (context, ref, child) {
                final value = ref.watch(
                  appSettingsProvider.select((settings) => settings.themeMode),
                );
                return Expander(
                  leading: const Icon(FluentIcons.circle_half_full),
                  header: Text(l10n.theme),
                  trailing: Text(value.name.titleCased),
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final mode in ThemeMode.values)
                        Padding(
                          padding: ThemeMode.values.last == mode
                              ? EdgeInsets.zero
                              : const EdgeInsets.only(bottom: 10.0),
                          child: RadioButton(
                            content: Text(mode.name.titleCased),
                            checked: value == mode,
                            onChanged: (value) async {
                              ref.read(appSettingsProvider).setThemeMode(mode);
                              WidgetsBinding.instance.addPostFrameCallback((
                                _,
                              ) async {
                                await Future.delayed(
                                  const Duration(milliseconds: 150),
                                  () async {
                                    if (context.mounted) {
                                      await ref
                                          .read(appSettingsProvider)
                                          .setWindowEffect(
                                            context,
                                            AppData.appSettings.windowEffect,
                                          );
                                    }
                                  },
                                );
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                final value = ref.watch(
                  appSettingsProvider.select(
                    (settings) => settings.windowEffect,
                  ),
                );
                return Expander(
                  leading: const Icon(FluentIcons.format_painter),
                  header: Text(l10n.windowEffect),
                  trailing: Text(value.name.titleCased),
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: List.from(
                      WindowsFluentEffect.values.map(
                        (e) => Padding(
                          padding: WindowsFluentEffect.values.last == e
                              ? EdgeInsets.zero
                              : const EdgeInsets.only(bottom: 10.0),
                          child: RadioButton(
                            content: Text(e.name.titleCased),
                            checked: value == e,
                            onChanged: (value) async {
                              await ref
                                  .read(appSettingsProvider)
                                  .setWindowEffect(context, e);
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                final value = ref.watch(
                  appSettingsProvider.select(
                    (settings) =>
                        Tuple2(settings.accentMode, settings.customAccent),
                  ),
                );
                final accentMode = value.item1;
                final customAccent = value.item2;
                return Expander(
                  leading: const Icon(FluentIcons.color),
                  header: Text(l10n.accent),
                  trailing: Card(
                    backgroundColor: theme.accentColor,
                    child: const SizedBox(height: 4, width: 4),
                  ),
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${l10n.mode}: ',
                            style: theme.typography.bodyStrong,
                          ),
                          ComboBox<AccentMode>(
                            value: accentMode,
                            items: List.from(
                              AccentMode.values.map(
                                (e) => ComboBoxItem<AccentMode>(
                                  value: e,
                                  child: Text(e.name.titleCased),
                                ),
                              ),
                            ),
                            onChanged: (val) {
                              if (val != null) {
                                ref
                                    .read(appSettingsProvider)
                                    .setAccentMode(val);
                              }
                            },
                          ),
                          const SizedBox(width: 6),
                          for (var color
                              in theme.accentColor.swatch.entries) ...[
                            Container(
                              height: 20,
                              width: 20,
                              color: color.value,
                            ),
                          ],
                          if (kDebugMode) ...[
                            const SizedBox(width: 8),
                            Flexible(
                              child: Builder(
                                builder: (context) {
                                  final color = HSLColor.fromColor(
                                    theme.accentColor,
                                  );
                                  return Text(
                                    'H:${color.hue.toStringAsFixed(2)} S:${color.saturation} L:${color.lightness.toStringAsFixed(2)}',
                                    maxLines: 1,
                                  );
                                },
                              ),
                            ),
                          ],
                        ],
                      ),
                      Visibility(
                        visible: accentMode == AccentMode.custom,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: mt.Material(
                            child: ColorPicker(
                              color: customAccent,
                              enableOpacity: false,
                              enableTonalPalette: false,
                              showColorCode: true,
                              showRecentColors: true,
                              enableShadesSelection: false,
                              recentColors: [
                                for (var colorInt
                                    in AppData.defaultAccents) ...[
                                  Color(colorInt),
                                ],
                              ],
                              pickersEnabled: const {
                                ColorPickerType.both: false,
                                ColorPickerType.primary: true,
                                ColorPickerType.accent: false,
                                ColorPickerType.bw: false,
                                ColorPickerType.custom: false,
                                ColorPickerType.wheel: true,
                              },
                              onColorChanged: (val) {
                                ref
                                    .read(appSettingsProvider)
                                    .setAccentColor(val);
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
