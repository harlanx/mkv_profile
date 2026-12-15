import 'package:fluent_ui/fluent_ui.dart';
import 'package:window_manager/window_manager.dart';

import '../../data/app_data.dart';

/// FluentAppBar is a custom app bar that matches the Fluent Theme (Windows 11).
/// It is not the same as the generic title bar for windows which can also be
/// configured with the window_manager package.
class FluentAppBar extends StatelessWidget {
  const FluentAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final iconSize = FluentTheme.of(context).iconTheme.size;
    return TitleBar(
      height: 34,
      isBackButtonVisible: false,
      icon: Padding(
        padding: const EdgeInsetsDirectional.only(start: 16),
        child: Image.asset(
          'assets/icons/mkv_profile.png',
          height: iconSize,
          width: iconSize,
        ),
      ),
      title: const Text(AppData.appTitle),
      captionControls: const WindowButtons(),
      onDragStarted: () {
        WindowManager.instance.getCurrent()?.startDragging();
      },
    );
  }
}

class WindowButtons extends StatelessWidget {
  const WindowButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final FluentThemeData theme = FluentTheme.of(context);

    return SizedBox(
      width: 138,
      height: 50,
      child: WindowCaption(
        brightness: theme.brightness,
        backgroundColor: Colors.transparent,
      ),
    );
  }
}
