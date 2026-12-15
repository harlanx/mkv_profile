import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../models/models.dart';
import 'ai_file_identification.dart';
import 'ai_provider.dart';

class GeminiFileIdentifier {
  GeminiFileIdentifier._();

  static const _model = 'gemini-flash-latest';

  static Future<String?> readApiKey() => AiApiKeys.read(AiProvider.gemini);

  static Future<void> saveApiKey(String key) =>
      AiApiKeys.save(AiProvider.gemini, key);

  static Future<void> clearApiKey() => AiApiKeys.clear(AiProvider.gemini);

  static Future<AiFileIdentification> identify(Show show) async {
    final apiKey = await readApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw StateError('Add a Gemini API key in Settings > Miscellaneous.');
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
          Uri.https(
            'generativelanguage.googleapis.com',
            '/v1beta/models/$_model:generateContent',
          ),
          headers: {
            'Content-Type': 'application/json',
            'x-goog-api-key': apiKey,
          },
          body: jsonEncode({
            'systemInstruction': {
              'parts': [
                {
                  'text':
                      'Identify movie or TV episode filenames. Infer the '
                      'series/movie title, season, episode number and episode '
                      'title from the supplied filenames and relative folders. '
                      'Do not invent details when uncertain: use null for '
                      'unknown season/episode and an empty string for unknown '
                      'episode title. Keep every input id exactly once. Return '
                      'only JSON matching the requested schema.',
                },
              ],
            },
            'contents': [
              {
                'parts': [
                  {
                    'text': jsonEncode({
                      'showFolder': path.basename(show.directory.path),
                      'showType': show is Movie ? 'movie' : 'series',
                      'files': inputFiles,
                    }),
                  },
                ],
              },
            ],
            'generationConfig': {
              'responseMimeType': 'application/json',
              'responseSchema': {
                'type': 'OBJECT',
                'properties': {
                  'showTitle': {'type': 'STRING'},
                  'items': {
                    'type': 'ARRAY',
                    'items': {
                      'type': 'OBJECT',
                      'properties': {
                        'id': {'type': 'INTEGER'},
                        'season': {'type': 'INTEGER', 'nullable': true},
                        'episode': {'type': 'INTEGER', 'nullable': true},
                        'episodeTitle': {'type': 'STRING'},
                        'confidence': {
                          'type': 'NUMBER',
                          'minimum': 0,
                          'maximum': 1,
                        },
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
                'required': ['showTitle', 'items'],
              },
            },
          }),
        )
        .timeout(const Duration(seconds: 90));

    if (response.statusCode != 200) {
      throw GeminiRequestException(
        'Gemini request failed (${response.statusCode}): '
        '${_errorMessage(response.body)}',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final candidates = decoded['candidates'] as List?;
    if (candidates == null || candidates.isEmpty) {
      throw const FormatException('Gemini returned no suggestions.');
    }
    final content = candidates.first['content'] as Map<String, dynamic>;
    final parts = content['parts'] as List;
    final text = parts
        .whereType<Map>()
        .map((part) => part['text'])
        .whereType<String>()
        .join();
    final result = jsonDecode(text) as Map<String, dynamic>;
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
        'Gemini returned no usable file suggestions.',
      );
    }

    return AiFileIdentification(
      showTitle: result['showTitle'] is String
          ? (result['showTitle'] as String).trim()
          : '',
      suggestions: suggestions,
    );
  }

  static int? _positiveOrNull(Object? value) =>
      value is int && value > 0 ? value : null;

  static String _errorMessage(String body) {
    try {
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      return decoded['error']?['message']?.toString() ?? body;
    } on Object {
      return body;
    }
  }
}

class GeminiRequestException implements Exception {
  const GeminiRequestException(this.message);

  final String message;

  @override
  String toString() => message;
}
