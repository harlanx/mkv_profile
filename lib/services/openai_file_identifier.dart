import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../models/models.dart';
import 'ai_file_identification.dart';
import 'ai_provider.dart';

class OpenAiFileIdentifier {
  OpenAiFileIdentifier._();

  static const _model = 'gpt-6-luna';

  static Future<String?> readApiKey() => AiApiKeys.read(AiProvider.openAi);

  static Future<void> saveApiKey(String key) =>
      AiApiKeys.save(AiProvider.openAi, key);

  static Future<void> clearApiKey() => AiApiKeys.clear(AiProvider.openAi);

  static Future<AiFileIdentification> identify(Show show) async {
    final apiKey = await readApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw StateError('Add an OpenAI API key in Settings > Miscellaneous.');
    }

    final videos = show is Movie ? [show.video] : (show as Series).allVideos;
    final inputFiles = [
      for (var i = 0; i < videos.length; i++)
        {
          'id': i,
          'fileName': path.basename(videos[i].mainFile.path),
          'directory': path.relative(
            videos[i].mainFile.parent.path,
            from: show.directory.path,
          ),
        },
    ];

    final response = await http
        .post(
          Uri.https('api.openai.com', '/v1/responses'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $apiKey',
          },
          body: jsonEncode({
            'model': _model,
            'store': false,
            'max_output_tokens': 4096,
            'tools': [
              {'type': 'web_search'},
            ],
            'input': [
              {
                'role': 'system',
                'content': [
                  {
                    'type': 'input_text',
                    'text':
                        'Identify the movie or TV series and its files. Use '
                        'web search to verify public metadata such as the '
                        'canonical title, release year, season/episode numbers, '
                        'and episode titles. Treat filenames and folders as '
                        'clues, and do not guess. Technical media properties '
                        'and track properties are not requested. Use null for '
                        'unknown numbers and an empty string for unknown text. '
                        'Keep every input id exactly once.',
                  },
                ],
              },
              {
                'role': 'user',
                'content': [
                  {
                    'type': 'input_text',
                    'text': jsonEncode({
                      'showFolder': path.basename(show.directory.path),
                      'showType': show is Movie ? 'movie' : 'series',
                      'files': inputFiles,
                    }),
                  },
                ],
              },
            ],
            'text': {
              'format': {
                'type': 'json_schema',
                'name': 'file_identification',
                'strict': true,
                'schema': {
                  'type': 'object',
                  'additionalProperties': false,
                  'properties': {
                    'showTitle': {'type': 'string'},
                    'year': {'type': 'string'},
                    'items': {
                      'type': 'array',
                      'items': {
                        'type': 'object',
                        'additionalProperties': false,
                        'properties': {
                          'id': {'type': 'integer'},
                          'season': {
                            'anyOf': [
                              {'type': 'integer'},
                              {'type': 'null'},
                            ],
                          },
                          'episode': {
                            'anyOf': [
                              {'type': 'integer'},
                              {'type': 'null'},
                            ],
                          },
                          'episodeTitle': {'type': 'string'},
                          'confidence': {'type': 'number'},
                        },
                        'required': [
                          'id',
                          'season',
                          'episode',
                          'episodeTitle',
                          'confidence',
                        ],
                      },
                    },
                  },
                  'required': ['showTitle', 'year', 'items'],
                },
              },
            },
          }),
        )
        .timeout(const Duration(seconds: 90));

    if (response.statusCode != 200) {
      throw OpenAiRequestException(
        'OpenAI request failed (${response.statusCode}): '
        '${_errorMessage(response.body)}',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final output = decoded['output'] as List?;
    if (output == null) {
      throw const FormatException('OpenAI returned no suggestions.');
    }
    final outputText = <String>[];
    for (final item in output.whereType<Map>()) {
      final content = item['content'];
      if (content is! List) continue;
      for (final part in content.whereType<Map>()) {
        if (part['type'] == 'refusal') {
          throw OpenAiRequestException(
            part['refusal']?.toString() ?? 'OpenAI declined the request.',
          );
        }
        if (part['type'] == 'output_text' && part['text'] is String) {
          outputText.add(part['text'] as String);
        }
      }
    }
    if (outputText.isEmpty) {
      throw const FormatException('OpenAI returned no usable text output.');
    }

    final result = jsonDecode(outputText.join()) as Map<String, dynamic>;
    final rawItems = result['items'] as List;
    final suggestions = <AiFileSuggestion>[];
    final usedIds = <int>{};
    for (final raw in rawItems) {
      if (raw is! Map) continue;
      final id = raw['id'];
      if (id is! int || id < 0 || id >= videos.length || !usedIds.add(id)) {
        continue;
      }
      suggestions.add(
        AiFileSuggestion(
          video: videos[id],
          season: _positiveOrNull(raw['season']),
          episode: _positiveOrNull(raw['episode']),
          episodeTitle: raw['episodeTitle'] is String
              ? raw['episodeTitle'] as String
              : '',
          confidence:
              (raw['confidence'] as num?)?.toDouble().clamp(0, 1).toDouble() ??
              0,
        ),
      );
    }
    if (suggestions.isEmpty) {
      throw const FormatException(
        'OpenAI returned no usable file suggestions.',
      );
    }

    return AiFileIdentification(
      showTitle: result['showTitle'] is String
          ? (result['showTitle'] as String).trim()
          : '',
      year: _validYear(result['year']),
      suggestions: suggestions,
    );
  }

  static int? _positiveOrNull(Object? value) =>
      value is int && value > 0 ? value : null;

  static String _validYear(Object? value) =>
      value is String && RegExp(r'^\d{4}$').hasMatch(value.trim())
      ? value.trim()
      : '';

  static String _errorMessage(String body) {
    try {
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      return decoded['error']?['message']?.toString() ?? body;
    } on Object {
      return body;
    }
  }
}

class OpenAiRequestException implements Exception {
  const OpenAiRequestException(this.message);

  final String message;

  @override
  String toString() => message;
}
