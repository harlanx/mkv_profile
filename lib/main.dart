import 'package:flutter/foundation.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:system_theme/system_theme.dart';
import 'package:window_manager/window_manager.dart';

import '../data/app_data.dart';
import '../screens/main_screen.dart';
import '../utilities/utilities.dart';

final _appRouter = GoRouter(
  navigatorKey: AppData.mainNavigatorKey,
  initialLocation: '/',
  routes: [GoRoute(path: '/', builder: (context, state) => const MainScreen())],
);

void main() async {
  // flutter bindings
  WidgetsFlutterBinding.ensureInitialized();
  // this app
  await AppData.init();
  // system_theme
  await SystemTheme.accentColor.load();
  // Configure the native window before showing it.
  final window = WindowManager.instance.getCurrent()!;
  window.minimumSize = const Size(800, 500).toNative();
  window.setSize(AppData.appSettings.windowSize.toNative(), false);
  window.title = AppData.appTitle;
  window.titleBarStyle = TitleBarStyle.hidden;
  window.isWindowControlButtonsVisible = false;
  window.isVisibleInTaskbar = true;
  window.center();
  if (AppData.appSettings.isMaximized) {
    window.maximize();
  }
  window.show();
  // Disables any printing in production.
  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  Window? _window;
  ListenerId? _windowListenerId;

  @override
  void initState() {
    super.initState();
    _window = WindowManager.instance.getCurrent();
    _windowListenerId = _window?.addListener(_onWindowEvent);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    final listenerId = _windowListenerId;
    if (listenerId != null) {
      _window?.removeListener(listenerId);
    }
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    // Update app theme when user changes dark or light mode in windows personalization settings
    AppData.appSettings.setThemeMode(AppData.appSettings.themeMode);

    super.didChangePlatformBrightness();
  }

  Future<void> _onWindowEvent(WindowEvent event) async {
    final window = _window;
    if (window == null) return;

    switch (event) {
      case WindowCloseRequestedEvent(:final request):
        if (AppData.tasks.active) {
          request.cancel();
          window.minimize();
        } else {
          await AppData.save();
        }
      case WindowResizedEvent(:final newSize):
        AppData.appSettings.windowSize = newSize.toSize();
      case WindowMaximizedEvent():
        AppData.appSettings.isMaximized = true;
      case WindowRestoredEvent():
        AppData.appSettings.isMaximized = window.isMaximized;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(
      appSettingsProvider.select(
        (settings) =>
            (settings.accentColor, settings.themeMode, settings.locale),
      ),
    );
    return SystemThemeBuilder(
      builder: (context, systemAccent) {
        AppData.appSettings.currentSystemAccent = systemAccent;
        final accentColor = value.$1;
        final themeMode = value.$2;
        final locale = value.$3;

        return FluentApp.router(
          //showPerformanceOverlay: true,
          debugShowCheckedModeBanner: false,
          title: AppData.appTitle,
          routerConfig: _appRouter,
          color: accentColor,
          themeMode: themeMode,
          theme: AppData.appSettings.lightTheme,
          darkTheme: AppData.appSettings.darkTheme,
          localizationsDelegates: [
            // Defined localizations that isn't available from fluent_ui package yet.
            // Use i18n manager for locally managing translations
            // though unmaintained, it's still working as expected
            // https://github.com/gilmarsquinelato/i18n-manager
            CustomFluentLocalizationDelegate(),
            // fluent_ui localization delegate
            FluentLocalizations.delegate,
            // Generated localization delegates
            ...AppLocalizations.localizationsDelegates,
          ],
          supportedLocales: const [...AppLocalizations.supportedLocales],
          locale: locale,
          localeResolutionCallback: (currentLocale, supportedLocales) {
            if (AppLocalizations.supportedLocales.contains(currentLocale)) {
              return currentLocale;
            }
            // Locale fallback
            return const Locale('en');
          },
        );
      },
    );
  }
}
