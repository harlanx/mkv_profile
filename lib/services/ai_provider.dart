import 'package:flutter_secure_storage/flutter_secure_storage.dart';

enum AiProvider { gemini, openAi }

class AiApiKeys {
  AiApiKeys._();

  static const _storage = FlutterSecureStorage();

  static String _keyFor(AiProvider provider) => switch (provider) {
    AiProvider.gemini => 'gemini_api_key',
    AiProvider.openAi => 'openai_api_key',
  };

  static Future<String?> read(AiProvider provider) =>
      _storage.read(key: _keyFor(provider));

  static Future<void> save(AiProvider provider, String value) async {
    if (value.trim().isEmpty) {
      await clear(provider);
    } else {
      await _storage.write(key: _keyFor(provider), value: value.trim());
    }
  }

  static Future<void> clear(AiProvider provider) =>
      _storage.delete(key: _keyFor(provider));
}
