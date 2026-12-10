import 'package:flutter/foundation.dart';

import '../models/models.dart';
import '../utilities/utilities.dart';

class OutputNotifier extends ChangeNotifier {
  final Map<int, OutputBasic> _items = {};
  Map<int, OutputBasic> get items => _items;
  final Set<int> _selected = {};
  int _nextId = 0;
  Set<int> get selected => _selected;

  void load() {
    final outputsJson = AppDatabase.getStringList('Outputs') ?? [];
    _items.clear();
    _selected.clear();
    _nextId = 0;
    for (final outputJson in outputsJson) {
      try {
        final decoded = jsonDecode(outputJson);
        if (decoded is! Map) continue;
        final output = OutputBasic.fromJson(Map<String, dynamic>.from(decoded));
        _items[_nextId++] = output;
      } on Object catch (error) {
        debugPrint('Skipping invalid saved output: $error');
      }
    }
  }

  Future<void> save() async {
    final toBeSaved = _items.values.map((e) => jsonEncode(e)).toList();
    await AppDatabase.setStringList('Outputs', toBeSaved);
  }

  void add(List<OutputBasic> outputResults) {
    for (final output in outputResults) {
      _items[_nextId++] = output;
    }
    notifyListeners();
  }

  void remove(Set<int> keys) {
    _selected.removeAll(keys);
    for (var key in keys) {
      _items.remove(key);
    }
    notifyListeners();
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
