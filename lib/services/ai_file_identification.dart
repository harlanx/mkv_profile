import '../models/models.dart';

class AiFileIdentification {
  const AiFileIdentification({
    required this.showTitle,
    required this.year,
    required this.suggestions,
  });

  final String showTitle;
  final String year;
  final List<AiFileSuggestion> suggestions;
}

class AiFileSuggestion {
  const AiFileSuggestion({
    required this.video,
    required this.season,
    required this.episode,
    required this.episodeTitle,
    required this.confidence,
  });

  final Video video;
  final int? season;
  final int? episode;
  final String episodeTitle;
  final double confidence;
}
