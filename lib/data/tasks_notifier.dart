import 'package:flutter/foundation.dart';

import '../data/app_data.dart';
import '../models/models.dart';
import '../services/app_services.dart';

class TaskNotifier extends InputBasic with ChangeNotifier {
  TaskNotifier(Show item, UserProfile profile)
    : super(show: item, profile: profile) {
    total = item is Movie ? 1 : (item as Series).allVideos.length;
  }

  double progress = 0;
  late final int total;
  int completed = 0;

  void updateProgress(double value) {
    final clampedValue = value.clamp(0, 100).toDouble();

    progress = ((completed + (clampedValue / 100)) / total) * 100;

    notifyListeners();
  }

  void increaseCompleted({int count = 1, bool notify = false}) {
    completed += count;
    if (notify) {
      notifyListeners();
    }
  }

  void updateProfile(UserProfile profile) {
    this.profile = profile;
    notifyListeners();
  }
}

class TaskListNotifier extends ChangeNotifier {
  final Map<int, TaskNotifier> _items = {};
  final Set<int> _selected = {};
  int _nextId = 0;
  int _itemsRevision = 0;
  Set<int> get selected => _selected;
  Map<int, TaskNotifier> get items => _items;
  int get itemsRevision => _itemsRevision;
  bool active = false;

  void updateStatus(bool value) {
    active = value;
    ShowMerger.active = active;
    notifyListeners();
  }

  void add(ShowNotifier show) {
    _items[_nextId++] = TaskNotifier(show.show, show.profile);
    _itemsRevision++;
    notifyListeners();
  }

  void remove(Iterable<int> keys) {
    _selected.removeAll(keys);

    var changed = false;
    for (var key in keys) {
      changed = _items.remove(key) != null || changed;
    }
    if (changed) {
      _itemsRevision++;
    }
    notifyListeners();
  }

  void modifiedProfile(UserProfile profile) {
    final fallbackProfile = AppData.profiles.items.entries.first.value;
    for (var taskN in _items.values) {
      if (taskN.profile == profile) {
        taskN.updateProfile(fallbackProfile);
      }
    }
  }

  void addSelected(Set<int> keys) {
    _selected.addAll(keys);
    notifyListeners();
  }

  void removeSelected(Set<int> keys) {
    _selected.removeAll(keys);
    notifyListeners();
  }
}
