import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// SQLite-backed key/value storage with a one-time import from the former
/// SharedPreferences store.
class AppDatabase {
  static late Database _database;
  static final Map<String, Object> _values = {};

  static Future<void> init() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    final supportDirectory = await getApplicationSupportDirectory();
    final databasePath = path.join(supportDirectory.path, 'mkv_profile.db');
    _database = await databaseFactory.openDatabase(
      databasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE preferences (
              key TEXT PRIMARY KEY,
              value TEXT NOT NULL,
              type TEXT NOT NULL
            )
          ''');
          await db.execute('''
            CREATE TABLE metadata (
              key TEXT PRIMARY KEY,
              value TEXT NOT NULL
            )
          ''');
        },
      ),
    );

    await _importSharedPreferencesOnce(
      path.join(supportDirectory.path, 'shared_preferences.json'),
    );
    final rows = await _database.query('preferences');
    _values.clear();
    for (final row in rows) {
      try {
        _values[row['key']! as String] = _decode(
          row['type']! as String,
          row['value']! as String,
        );
      } on Object catch (error) {
        debugPrint('Skipping invalid saved preference: $error');
      }
    }
  }

  static Future<void> _importSharedPreferencesOnce(
    String legacyFilePath,
  ) async {
    const migrationKey = 'shared_preferences_import_v1';
    final migration = await _database.query(
      'metadata',
      columns: ['value'],
      where: 'key = ?',
      whereArgs: [migrationKey],
      limit: 1,
    );
    if (migration.isNotEmpty) return;

    final legacyFile = File(legacyFilePath);
    Map<String, dynamic> legacyValues = {};
    if (legacyFile.existsSync()) {
      try {
        final decoded = jsonDecode(await legacyFile.readAsString());
        if (decoded is Map) {
          legacyValues = Map<String, dynamic>.from(decoded);
        } else {
          debugPrint('Ignoring invalid legacy preferences file.');
        }
      } on Object catch (error) {
        debugPrint('Ignoring unreadable legacy preferences: $error');
      }
    }
    await _database.transaction((txn) async {
      for (final entry in legacyValues.entries) {
        // Windows SharedPreferences stores keys with this platform prefix.
        if (!entry.key.startsWith('flutter.')) continue;
        final value = entry.value;
        late final String type;
        late final String encodedValue;
        try {
          (type, encodedValue) = _encode(value);
        } on ArgumentError catch (error) {
          debugPrint('Skipping unsupported legacy preference: $error');
          continue;
        }
        await txn.insert('preferences', {
          'key': entry.key.substring('flutter.'.length),
          'value': encodedValue,
          'type': type,
        }, conflictAlgorithm: ConflictAlgorithm.ignore);
      }
      await txn.insert('metadata', {
        'key': migrationKey,
        'value': DateTime.now().toUtc().toIso8601String(),
      });
    });
  }

  static (String, String) _encode(Object value) {
    if (value is bool) return ('bool', jsonEncode(value));
    if (value is int) return ('int', jsonEncode(value));
    if (value is double) return ('double', jsonEncode(value));
    if (value is String) return ('string', jsonEncode(value));
    if (value is List && value.every((item) => item is String)) {
      return ('stringList', jsonEncode(value));
    }
    throw ArgumentError.value(value, 'value', 'Unsupported preference type');
  }

  static Object _decode(String type, String value) {
    final decoded = jsonDecode(value);
    return switch (type) {
      'bool' => decoded as bool,
      'int' => decoded as int,
      'double' => (decoded as num).toDouble(),
      'string' => decoded as String,
      'stringList' => (decoded as List<dynamic>).cast<String>(),
      _ => throw FormatException('Unknown preference type: $type'),
    };
  }

  static Future<bool> _set(String key, Object value) async {
    final (type, encodedValue) = _encode(value);
    await _database.insert('preferences', {
      'key': key,
      'value': encodedValue,
      'type': type,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    _values[key] = value;
    return true;
  }

  static Future<bool> setBool(String key, bool value) => _set(key, value);
  static Future<bool> setDouble(String key, double value) => _set(key, value);
  static Future<bool> setInt(String key, int value) => _set(key, value);
  static Future<bool> setString(String key, String value) => _set(key, value);
  static Future<bool> setStringList(String key, List<String> value) =>
      _set(key, List<String>.from(value));

  static bool? getBool(String key) => _values[key] as bool?;
  static double? getDouble(String key) => _values[key] as double?;
  static int? getInt(String key) => _values[key] as int?;
  static String? getString(String key) => _values[key] as String?;
  static List<String>? getStringList(String key) =>
      (_values[key] as List<String>?)?.toList();

  static Future<bool> remove(String key) async {
    await _database.delete('preferences', where: 'key = ?', whereArgs: [key]);
    return _values.remove(key) != null;
  }

  static Future<bool> clear() async {
    await _database.delete('preferences');
    _values.clear();
    return true;
  }
}
