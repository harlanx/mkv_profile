// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get movie => 'Movie';

  @override
  String get series => 'Series';

  @override
  String get home => 'Home';

  @override
  String get tasks => 'Tasks';

  @override
  String get outputs => 'Outputs';

  @override
  String get settings => 'Settings';

  @override
  String get folder => 'Folder';

  @override
  String get file => 'File';

  @override
  String get embedded => 'Embedded';

  @override
  String get name => 'Name';

  @override
  String get type => 'Type';

  @override
  String get size => 'Size';

  @override
  String get timeStamp => 'Timestamp';

  @override
  String get contentPreview => 'Content preview';

  @override
  String get show => 'Show';

  @override
  String get video => 'Video';

  @override
  String get audio => 'Audio';

  @override
  String get audios => 'Audios';

  @override
  String get subtitle => 'Subtitle';

  @override
  String get subtitles => 'Subtitles';

  @override
  String get chapter => 'Chapter';

  @override
  String get chapters => 'Chapters';

  @override
  String get entries => 'Entries';

  @override
  String get attachment => 'Attachment';

  @override
  String get attachments => 'Attachments';

  @override
  String get source => 'Source';

  @override
  String get folderTitle => 'Folder title';

  @override
  String itemNameCantBeEmpty(String itemType) {
    return '$itemType name cannot be empty';
  }

  @override
  String itemNameContainInvalid(String itemType) {
    return '$itemType name contains invalid characters';
  }

  @override
  String get outputFileTitle => 'Output file title';

  @override
  String get trackTitle => 'Track title';

  @override
  String get language => 'Language';

  @override
  String get extraOptions => 'Extra options';

  @override
  String get extraOptionsHint => 'Use variable %id% for track id';

  @override
  String get copyCommandHint => 'Copy mkvmerge command';

  @override
  String get copiedHint => 'Copied to clipboard!';

  @override
  String get include_description =>
      'Enable to include this item in the muxing process.';

  @override
  String flag_descriptions(String flag) {
    String _temp0 = intl.Intl.selectLogic(flag, {
      'enabled': 'Enable to set the enabled flag on this item.\nUsually a flag on tracks that will only be considered for playback by media players.',
      'default': 'Enable to set the default flag on this item.\nUsually a flag on tracks that is automatically chosen by the media player unless the user overrides it.',
      'original_language': 'Enable to set the original language flag on this item.\nUsually a flag on Audio and Subtitle tracks that are the same with the content origin\'s language.',
      'forced': 'Enable to set the forced flag on this item.\nThis flag can be used on Subtitle tracks that only has translations for the non-native language spoken in content\'s scenes.\nUsually a flag for Subtitle tracks that forces itself to be played on any media player that supports it.',
      'commentary': 'Enable to set the commentary flag on this item.\nUsually a flag on Audio and Subtitle tracks that has the commentary of individuals/groups who worked on that content.',
      'hearing_impaired': 'Enable to set the hearing impaired (SDH) flag on this item.\nUsually a flag on Subtitle tracks that has descriptions to auditory information from the content.',
      'visual_impaired': 'Enable to set the visual impaired (AD) flag on this item.\nUsually a flag on Audio tracks that narrates the content\'s scenes.',
      'text_description': 'Enable to set the text description (TD) flag on this item.\nUsually a flag on Subtitle tracks for the Audio tracks that narrates the content\'s scenes.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get remove_chapters_description =>
      'Enable to remove all of the embedded chapters.\nChapters is usually found in mkv files and can be hand generated on a chapter editor or muxed using a chapter file.';

  @override
  String get remove_attachments_description =>
      'Enable to remove all of the embedded attachments.\nAttachments is usually found in mkv files with custom image poster thumbnail and rarely on ass/ssa subtitles with non-embedded font on itself.';

  @override
  String get documentation => 'documentation';

  @override
  String get profile => 'Profile';

  @override
  String get profiles => 'Profiles';

  @override
  String get dropFoldersHere => 'Drop folders here';

  @override
  String get selectFromList => 'Select from list';

  @override
  String get addFolder => 'Add folder';

  @override
  String get removeAll => 'Remove all';

  @override
  String get addToQueue => 'Add to queue';

  @override
  String get startTasks => 'Start tasks';

  @override
  String get remove => 'Remove';

  @override
  String get progess => 'Progress';

  @override
  String get info => 'Info';

  @override
  String get date => 'Date';

  @override
  String get duration => 'Duration';

  @override
  String get status => 'Status';

  @override
  String taskStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'completed': 'Completed',
      'error': 'Error',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get preferences => 'Preferences';

  @override
  String get directoryScanLimit => 'Directory scan limit';

  @override
  String get maxActiveProcess => 'Maximum active processes';

  @override
  String get maxActiveProcessHint =>
      'Recommended value is 1. MKVMerge is not CPU intensive.\nIts bound to bandwidth of storage/networking devices and RAM. Running in parallel is not beneficial at all.';

  @override
  String get import => 'Import';

  @override
  String get export => 'Export';

  @override
  String get create => 'Create';

  @override
  String get createNewProfile => 'Create new profile';

  @override
  String get template => 'Template';

  @override
  String get okay => 'Okay';

  @override
  String get cancel => 'Cancel';

  @override
  String get continueStr => 'Continue';

  @override
  String get save => 'Save';

  @override
  String get discard => 'Discard';

  @override
  String get note => 'Note';

  @override
  String availableVariables(String templateType) {
    return 'Availble $templateType title variables';
  }

  @override
  String titleTemplate(String templateType) {
    return '$templateType title template';
  }

  @override
  String get showTitleNote => 'This will apply to the show\'s folder title';

  @override
  String get videoTitleNote =>
      'This will apply to the video file title and video track title';

  @override
  String get audioTitleNote => 'This will apply to the audio track title';

  @override
  String get subtitleTitleNote => 'This will apply to the subtitle track title';

  @override
  String get languages => 'Languages';

  @override
  String get selectedLanguages => 'Selected languages';

  @override
  String get selectTrackFlagsAndReorder =>
      'Select track flags and reorder which will set the Default flag based on order fallbacks';

  @override
  String get flags => 'Flags';

  @override
  String get selectedFlags => 'Selected flags';

  @override
  String get replaceTexts => 'Replace texts with custom replacement';

  @override
  String get add => 'Add';

  @override
  String get useFolderNameAsSource =>
      'Use folder name as source title (Recommended).\nOtherwise it will use the first video file\'s name as a source title of the show';

  @override
  String get personalization => 'Personalization';

  @override
  String get theme => 'Theme';

  @override
  String get accent => 'Accent';

  @override
  String get mode => 'Mode';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get misc => 'Miscellaneous';

  @override
  String get tools => 'Tools';

  @override
  String get download => 'Download';

  @override
  String get about => 'About';

  @override
  String get appName => 'App name';

  @override
  String get appDescription =>
      'Automatically manage and mux series or movie files to the common conventions used by media players and media servers. The GUI is intentionally made simple and is designed for least user interactions by implementing per profile configuration to manage files and generate a command to be used on muxing process.';

  @override
  String get version => 'Version';

  @override
  String get build => 'Build';

  @override
  String toolFound(String toolName) {
    return '$toolName is found and is ready for use';
  }

  @override
  String toolNotFound(String toolName) {
    return '$toolName is not found or the specified file is incorrect, the app will not work with wrong tools.';
  }

  @override
  String toolCannotChange(String toolName) {
    return 'Cannot change $toolName while being used';
  }

  @override
  String toolBrowse(String toolName) {
    return 'Browse the file for $toolName.';
  }

  @override
  String get profileName => 'Profile name';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get textModifier => 'Text Modifier';

  @override
  String get replacementHint => 'Replacement. Regex is allowed. (Single entry)';

  @override
  String get replaceablesHint =>
      'Replaceables. Regex is allowed. (Entry per line).\nRecommended to put longer text and longer regex pattern at the start of the list';

  @override
  String get caseSensitivityHint =>
      'Enable case sensitivity for the specified texts.';

  @override
  String get nonIso6392Hint =>
      'Indicates Non ISO 639-2 Language Codes. Players that do not support ISO 639-3\nLanguage Codes will display different language name such as \'und\' (Undetermined)';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get unsavedChangesHint =>
      'You have made some changes without saving. Do you want to save or discard them?';

  @override
  String get requirements => 'Requirements';

  @override
  String get missingTools => 'Missing tools';

  @override
  String get scanResult => 'Scan result';

  @override
  String toolLocation(String toolName) {
    return '$toolName location';
  }

  @override
  String replacementPreview(String replacement) {
    String _temp0 = intl.Intl.selectLogic(replacement, {
      'remove_string': 'Remove text',
      'replace_with_whitespace': 'Replace with whitespace',
      'other': '$replacement',
    });
    return '$_temp0';
  }

  @override
  String get checkUpdate => 'Check for updates';

  @override
  String get yes => 'Yes';

  @override
  String deleteItemConfirmation(String item) {
    return 'Are you sure you want to delete $item?';
  }

  @override
  String deleteItem(String item) {
    return 'Delete $item';
  }

  @override
  String newVersionAvailable(String version) {
    return 'New version available! $version';
  }

  @override
  String get youAreUsingLatestVersion => 'You are using the latest version';

  @override
  String trackExtraOptions(String trackType) {
    return '$trackType extra options';
  }

  @override
  String get include => 'Include';

  @override
  String get removeChapters => 'Remove Chapters';

  @override
  String get removeAttachments => 'Remove Attachments';

  @override
  String get edit => 'Edit';

  @override
  String get addAudios => 'Add Audios';

  @override
  String get addSubtitles => 'Add Subtitles';

  @override
  String get addChapters => 'Add Chapters';

  @override
  String get addAttachments => 'Add Attachments';

  @override
  String get resetAndUseDefault => 'Reset and use the default tool path';

  @override
  String get sameAsOutput => 'Same as output file title';

  @override
  String get textAlgorithmSubstitute => 'Text matching substitute algorithm';

  @override
  String get selectSubtitleLanguageToInclude =>
      'Select subtitle languages to include and choose to set as default';

  @override
  String get selectAudioLanguageToInclude =>
      'Select audio languages to include and choose to set as default';

  @override
  String get newModifiersAvailable => 'New text modifiers available!';

  @override
  String get modifiersUpdated =>
      'Default profiles\' text modifiers are updated to latest!';

  @override
  String get newPatternsAvailable =>
      'New season and episode patterns are available!';

  @override
  String get patternsUpdated =>
      'Season and episode patterns are updated to latest!';

  @override
  String get close => 'Close';

  @override
  String get setAsDefaultLanguage => 'Set as default language';

  @override
  String get mediaInfoToolInstruction =>
      'MKV Profile uses MediaInfo to read file metadata. Configure MediaInfo in Settings > Miscellaneous and select the correct 64-bit MediaInfo.dll file.';

  @override
  String get mkvmergeToolInstruction =>
      'MKV Profile uses mkvmerge to create and modify media files. Configure mkvmerge in Settings > Miscellaneous and select the mkvmerge.exe file.';

  @override
  String get scanNoVideosFound =>
      'No supported video files were found in this folder.';

  @override
  String get scanDirectoryLimit =>
      'The directory scan limit was reached. Increase it in Settings > Preferences to scan this folder.';

  @override
  String get scanNoCorrelation =>
      'The files could not be grouped into a movie or series.';

  @override
  String get geminiSettingsTitle => 'Gemini file identification';

  @override
  String get geminiSettingsDescription =>
      'Paste your Gemini API key from Google AI Studio. The key is stored in Windows secure storage. Only file names and relative folder names are sent to Gemini; video contents are never uploaded.';

  @override
  String get geminiApiKeyLabel => 'Gemini API key';

  @override
  String get getGeminiApiKey => 'Get a key from Google AI Studio';

  @override
  String get saveApiKey => 'Save key';

  @override
  String get clearApiKey => 'Remove key';

  @override
  String get apiKeySaved => 'API key saved.';

  @override
  String get apiKeyRemoved => 'API key removed.';

  @override
  String get identifyWithGemini => 'Suggest identification with Gemini';

  @override
  String get reviewGeminiSuggestions => 'Review Gemini suggestions';

  @override
  String get geminiReviewHint =>
      'Review or edit each suggestion. Select the rows to apply. File names will not be changed.';

  @override
  String get identifiedTitle => 'Movie or series title';

  @override
  String get seasonNumber => 'Season';

  @override
  String get episodeNumber => 'Episode';

  @override
  String get episodeTitle => 'Episode title';

  @override
  String get confidence => 'Confidence';

  @override
  String get applySelected => 'Apply selected';

  @override
  String get selectAll => 'Select all';

  @override
  String get identifyingFiles => 'Asking Gemini to identify files…';

  @override
  String geminiSuggestionFailed(Object error) {
    return 'Could not get Gemini suggestions: $error';
  }

  @override
  String get geminiKeyRequired =>
      'Add a Gemini API key in Settings > Miscellaneous first.';

  @override
  String get openAiSettingsTitle => 'OpenAI file identification';

  @override
  String get openAiSettingsDescription =>
      'Paste your OpenAI API key. The key is stored in Windows secure storage. Only file names and relative folder names are sent to OpenAI; video contents are never uploaded.';

  @override
  String get openAiApiKeyLabel => 'OpenAI API key';

  @override
  String get getOpenAiApiKey => 'Get a key from the OpenAI platform';

  @override
  String get identifyWithOpenAi => 'Suggest identification with OpenAI';

  @override
  String get openAiKeyRequired =>
      'Add an OpenAI API key in Settings > Miscellaneous first.';

  @override
  String aiSuggestionFailed(Object error) {
    return 'Could not get AI suggestions: $error';
  }

  @override
  String noSubtitlesForSeasons(String seasons) {
    return 'No subtitles were found for: $seasons';
  }
}
