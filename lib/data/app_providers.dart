import 'package:flutter_riverpod/legacy.dart';

import 'app_data.dart';
import '../models/user_profile.dart';

final showListProvider = ChangeNotifierProvider<ShowListNotifier>(
  (ref) => ShowListNotifier(),
);
final taskListProvider = ChangeNotifierProvider<TaskListNotifier>(
  (ref) => AppData.tasks,
);
final appSettingsProvider = ChangeNotifierProvider<AppSettingsNotifier>(
  (ref) => AppData.appSettings,
);
final outputProvider = ChangeNotifierProvider<OutputNotifier>(
  (ref) => AppData.outputs,
);
final userProfilesProvider = ChangeNotifierProvider<UserProfilesNotifier>(
  (ref) => AppData.profiles,
);

final currentShowProvider = ChangeNotifierProvider<ShowNotifier>(
  (ref) => throw UnimplementedError('A show provider scope is required.'),
);
final currentTaskProvider = ChangeNotifierProvider<TaskNotifier>(
  (ref) => throw UnimplementedError('A task provider scope is required.'),
);
final currentUserProfileProvider = ChangeNotifierProvider<UserProfile>(
  (ref) =>
      throw UnimplementedError('A user profile provider scope is required.'),
);
