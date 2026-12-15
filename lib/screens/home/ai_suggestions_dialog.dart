import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/services.dart';

import '../../services/ai_file_identification.dart';
import '../../utilities/utilities.dart';

import 'package:path/path.dart' as path;

class AiSuggestionsDialog extends StatefulWidget {
  const AiSuggestionsDialog({super.key, required this.identification});

  final AiFileIdentification identification;

  @override
  State<AiSuggestionsDialog> createState() => _AiSuggestionsDialogState();
}

class _AiSuggestionsDialogState extends State<AiSuggestionsDialog> {
  late final _showTitle = TextEditingController(
    text: widget.identification.showTitle,
  );
  late final _year = TextEditingController(text: widget.identification.year);
  late final _rows = widget.identification.suggestions
      .map(_SuggestionRow.new)
      .toList();
  bool _selectAll = true;

  @override
  void dispose() {
    _showTitle.dispose();
    _year.dispose();
    for (final row in _rows) {
      row.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 1000, maxHeight: 760),
      title: Text(l10n.reviewGeminiSuggestions),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.geminiReviewHint),
          const SizedBox(height: 12),
          InfoLabel(
            label: l10n.identifiedTitle,
            child: TextBox(controller: _showTitle),
          ),
          const SizedBox(height: 8),
          InfoLabel(
            label: 'Year',
            child: TextBox(
              controller: _year,
              placeholder: '—',
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Checkbox(
                checked: _selectAll,
                onChanged: (value) => setState(() {
                  _selectAll = value ?? false;
                  for (final row in _rows) {
                    row.selected = _selectAll;
                  }
                }),
                content: Text(l10n.selectAll),
              ),
              const Spacer(),
              SizedBox(width: 100, child: Text(l10n.seasonNumber)),
              SizedBox(width: 100, child: Text(l10n.episodeNumber)),
              SizedBox(width: 90, child: Text(l10n.confidence)),
            ],
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: _rows.length,
              itemBuilder: (context, index) {
                final row = _rows[index];
                final suggestion = row.suggestion;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Checkbox(
                          checked: row.selected,
                          onChanged: (value) => setState(() {
                            row.selected = value ?? false;
                            _selectAll = _rows.every((item) => item.selected);
                          }),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              path.basename(suggestion.video.mainFile.path),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FluentTheme.of(context)
                                  .typography
                                  .bodyStrong,
                            ),
                            const SizedBox(height: 4),
                            TextBox(
                              controller: row.title,
                              placeholder: l10n.episodeTitle,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 92,
                        child: TextBox(
                          controller: row.season,
                          placeholder: '—',
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 92,
                        child: TextBox(
                          controller: row.episode,
                          placeholder: '—',
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 82,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            '${(suggestion.confidence * 100).round()}%',
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      actions: [
        Button(
          child: Text(l10n.cancel),
          onPressed: () => Navigator.of(context).pop(),
        ),
        FilledButton(
          onPressed: _rows.any((row) => row.selected)
              ? () => Navigator.of(context).pop(_buildResult())
              : null,
          child: Text(l10n.applySelected),
        ),
      ],
    );
  }

  AiReviewResult _buildResult() => AiReviewResult(
    showTitle: _showTitle.text.trim(),
    year: _year.text.trim(),
    suggestions: [
      for (final row in _rows)
        if (row.selected)
          AiFileSuggestion(
            video: row.suggestion.video,
            season: int.tryParse(row.season.text),
            episode: int.tryParse(row.episode.text),
            episodeTitle: row.title.text.trim(),
            confidence: row.suggestion.confidence,
          ),
    ],
  );
}

class _SuggestionRow {
  _SuggestionRow(this.suggestion)
    : season = TextEditingController(text: suggestion.season?.toString() ?? ''),
      episode = TextEditingController(
        text: suggestion.episode?.toString() ?? '',
      ),
      title = TextEditingController(text: suggestion.episodeTitle);

  final AiFileSuggestion suggestion;
  final TextEditingController season;
  final TextEditingController episode;
  final TextEditingController title;
  bool selected = true;

  void dispose() {
    season.dispose();
    episode.dispose();
    title.dispose();
  }
}

class AiReviewResult {
  const AiReviewResult({
    required this.showTitle,
    required this.year,
    required this.suggestions,
  });

  final String showTitle;
  final String year;
  final List<AiFileSuggestion> suggestions;
}
