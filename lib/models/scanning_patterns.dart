class ScanningPatterns {
  ScanningPatterns({
    required this.season,
    required this.episode,
  });

  String season;
  String episode;

  ScanningPatterns copyWith({
    String? season,
    String? episode,
    bool? caseSensitive,
  }) =>
      ScanningPatterns(
        season: season ?? this.season,
        episode: episode ?? this.episode,
      );

  void update({String? season, String? episode}) {
    this.season = season ?? this.season;
    this.episode = episode ?? this.episode;
  }

  Map<String, dynamic> toJson() => {
        'season': season,
        'episode': episode,
      };

  factory ScanningPatterns.fromJson(Map<String, dynamic> json) =>
      ScanningPatterns(
        season: json['season'],
        episode: json['episode'],
      );
}
