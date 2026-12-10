class AppUpdate {
  AppUpdate({
    required this.isOutdated,
    required this.info,
    required this.isModifiersOutdated,
    required this.modifiersInfo,
    required this.isPatternsOutdated,
    required this.patternsInfo,
  });

  final bool isOutdated;
  final Map<String, dynamic> info;
  final bool isModifiersOutdated;
  final String modifiersInfo;
  final bool isPatternsOutdated;
  final String patternsInfo;
}
