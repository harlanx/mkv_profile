// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get movie => 'Pelikula';

  @override
  String get series => 'Serye';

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
  String get name => 'Pangalan';

  @override
  String get type => 'Klase';

  @override
  String get size => 'Laki';

  @override
  String get timeStamp => 'Timestamp';

  @override
  String get contentPreview => 'Preview ng nilalaman';

  @override
  String get show => 'Palabas';

  @override
  String get video => 'Bidyo';

  @override
  String get audio => 'Audio';

  @override
  String get audios => 'Mga audio';

  @override
  String get subtitle => 'Subtitle';

  @override
  String get subtitles => 'Mga subtitle';

  @override
  String get chapter => 'Chapter';

  @override
  String get chapters => 'Mga chapter';

  @override
  String get entries => 'Mga entry';

  @override
  String get attachment => 'Attachment';

  @override
  String get attachments => 'Mga attachment';

  @override
  String get source => 'Pinagmulan';

  @override
  String get folderTitle => 'Pangalan ng folder';

  @override
  String itemNameCantBeEmpty(String itemType) {
    return '$itemType name cannot be empty';
  }

  @override
  String itemNameContainInvalid(String itemType) {
    return '$itemType name contains invalid characters';
  }

  @override
  String get outputFileTitle => 'Pangalan ng output file';

  @override
  String get trackTitle => 'Pangalan ng track title';

  @override
  String get language => 'Lengguwahe';

  @override
  String get extraOptions => 'Extrang opsyon';

  @override
  String get extraOptionsHint => 'Gamitin ang variable %id% para sa track id';

  @override
  String get copyCommandHint => 'Kopyahin ang mkvmerge command';

  @override
  String get copiedHint => 'Nakopya na sa clipboard!';

  @override
  String get include_description =>
      'I-enable upang isama and aytem na ito item sa proseso muxing.';

  @override
  String flag_descriptions(String flag) {
    String _temp0 = intl.Intl.selectLogic(flag, {
      'enabled': 'I-enable upang ma-set ang enabled flag sa aytem na ito.\nKaraniwang flag sa tracks na tanging iko-konsidera lamang sa playback ng mga media player.',
      'default': 'I-enable upang ma-set and default flag sa aytem na ito.\nKaraniwang flag sa tracks na atomatikong pinipili ng media player maliban kung binago ng user.',
      'original_language': 'I-enable upang ma-set ang original language flag sa aytem na ito.\nKarawniwang flag sa Audio and Subtitle tracks na kaparehas ang orihinal na lengguwahe ng palabas.',
      'forced': 'I-enable upang ma set ang forced flag sa aytem na ito.\nMaaaring magamit ang flag na ito sa Subtitle tracks na may tanging pagsasalin lang sa lengguwaheng hindi madalas na ginamit sa palabas.\nKaraniwang flag para sa Subtitle tracks na pinipilit ang sariling ma-play sa anumang media player na sinusuportahan ito.',
      'commentary': 'I-enable upang ma-set ang commentary flag sa aytem na ito.\nKaraniwang flag sa Audio and Subtitle tracks na may komentarya ng indibidwal/grupo na gumawa ng palabas.',
      'hearing_impaired': 'I-enable upang ma set ang hearing impaired (SDH) flag sa aytem na ito.\nKaraniwang flag sa Subtitle tracks na may deskripsyon sa impormasyong pandinig mula sa palabas.',
      'visual_impaired': 'I-enable upang ma-set ang visual impaired (AD) flag sa aytem na ito.\nKaraniwang flag sa Audio tracks na nagsasalaysay ng pangyayari sa palabas.',
      'text_description': 'I-enable upang ma-set ang text description (TD) flag sa aytem na ito.\nKaraniwang flag sa Subtitle tracks para sa Audio tracks na nagsasalaysay ng pangyayari sa palabas.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get remove_chapters_description =>
      'I-enable upang tanggaling ang lahat ng embedded chapters.\nKaraniwang makikita and chapters sa mkv files at maaring gawin ng mano-mano sa isang chapter editor o kaya nama\'y na muxed gamit ang isang chapter file.';

  @override
  String get remove_attachments_description =>
      'I-enable upang tanggalin lahat ng embedded attachments.\nKaraniwang makikita ang attachments sa mkv files na may imahe ng poster bilang thumbnail at minsan nama\'y kapag ang ass/ssa subtitle ay hindi naka-embed ang font sa mismong file na iyon.';

  @override
  String get documentation => 'dokumentasyon';

  @override
  String get profile => 'Profile';

  @override
  String get profiles => 'Mga Profile';

  @override
  String get dropFoldersHere => 'Mag-drop ng folder dito';

  @override
  String get selectFromList => 'Pumili sa listahan';

  @override
  String get addFolder => 'Mag-add ng folder';

  @override
  String get removeAll => 'Alisin lahat';

  @override
  String get addToQueue => 'Idagdag sa queue';

  @override
  String get startTasks => 'Simulan ang tasks';

  @override
  String get remove => 'Alisin';

  @override
  String get progess => 'Progreso';

  @override
  String get info => 'Impormasyon';

  @override
  String get date => 'Petsa';

  @override
  String get duration => 'Durasyon';

  @override
  String get status => 'Istado';

  @override
  String taskStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'completed': 'Na-kumpleto',
      'error': 'May error',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get preferences => 'Kagustuhan';

  @override
  String get directoryScanLimit => 'Limitasyon ng pag-scan sa directory';

  @override
  String get maxActiveProcess => 'Pinakamaraming aktibong proseso';

  @override
  String get maxActiveProcessHint =>
      'Ang nire-rekomendang value ay 1. Ang MKVMerge ay hindi CPU intensive.\nIto ay nakaasa sa bandwidth ng storage/networking devices at RAM. Ang pagpapatakbo ng sabay-sabay ay walang benepisyo.';

  @override
  String get import => 'Mag-import';

  @override
  String get export => 'I-export';

  @override
  String get create => 'Gumawa';

  @override
  String get createNewProfile => 'Gumawa ng bagong profile';

  @override
  String get template => 'Template';

  @override
  String get okay => 'Okay';

  @override
  String get cancel => 'I-kansela';

  @override
  String get continueStr => 'Magpatuloy';

  @override
  String get save => 'I-save';

  @override
  String get discard => 'I-discard';

  @override
  String get note => 'Nota';

  @override
  String availableVariables(String templateType) {
    return 'Mga maaring magamit na $templateType variables sa pangalan nito';
  }

  @override
  String titleTemplate(String templateType) {
    return 'Template sa pangalan ng $templateType';
  }

  @override
  String get showTitleNote =>
      'Ito ay mag a-apply sa pangalan ng folder ng palabas';

  @override
  String get videoTitleNote =>
      'Ito ay mag a-apply sa pangalan ng file ng bidyo at sa pangalan ng track nito';

  @override
  String get audioTitleNote =>
      'Ito ay mag a-apply sa pangalan ng track ng audio';

  @override
  String get subtitleTitleNote =>
      'Ito ay mag a-apply sa pangalan ng track ng subtitle';

  @override
  String get languages => 'Mga lengguwahe';

  @override
  String get selectedLanguages => 'Mga pinili';

  @override
  String get selectTrackFlagsAndReorder =>
      'Pumili ng track flags at i-reorder, ito ay mag se-set ng Default flag base sa pagkakasunod ng fallbacks';

  @override
  String get flags => 'Flags';

  @override
  String get selectedFlags => 'Mga pinili';

  @override
  String get replaceTexts => 'Palitan ang text gamit ang ginustong pamalit';

  @override
  String get add => 'Mag-add';

  @override
  String get useFolderNameAsSource =>
      'Gamitin ang pangalan ng folder bilang source title (Recommended).\nKung hindi naman ay gagamitin ang pangalan ng unang video bilang source title para sa palabas';

  @override
  String get personalization => 'Personalisasyon';

  @override
  String get theme => 'Theme';

  @override
  String get accent => 'Accent';

  @override
  String get mode => 'Mode';

  @override
  String get changeLanguage => 'Baguhin ang lengguwahe';

  @override
  String get misc => 'Miscellaneous';

  @override
  String get tools => 'Mga tools';

  @override
  String get download => 'Download';

  @override
  String get about => 'About';

  @override
  String get appName => 'Pangalan ng app';

  @override
  String get appDescription =>
      'Awtomatikong i-manage at mag mux ng files ng serye o pelikula sa kadalasang conventions na ginagamit ng mga media players at media servers. Ang GUI ay intensyonal na ginawang simple at idinesenyo para sa pinaka kaunting kinakailangan na user interactions sa pamamagitan ng per profile na konpigrusayon sa pag-manage files at pag-generate ng commands na gagamitin para sa muxing process.';

  @override
  String get version => 'Beryson';

  @override
  String get build => 'Build';

  @override
  String toolFound(String toolName) {
    return 'Nahanap ang $toolName at maaari ng gamitin';
  }

  @override
  String toolNotFound(String toolName) {
    return 'Hindi mahanap ang $toolName o kaya nama\'y ang file na pinili ay hindi akma, ang app na ito ay hindi gagana na may maling kagamitan.';
  }

  @override
  String toolCannotChange(String toolName) {
    return 'Hindi maaring baguhin ang $toolName habang ginagamit';
  }

  @override
  String toolBrowse(String toolName) {
    return 'I-browse and file para sa $toolName';
  }

  @override
  String get profileName => 'Pangalan ng profile';

  @override
  String get nameCannotBeEmpty => 'Hindi maaaring blangko ang pangalan';

  @override
  String get textModifier => 'Text Modifier';

  @override
  String get replacementHint =>
      'Ang ipapalit. Maaaring gumamit ng Regex. (Isa lamang)';

  @override
  String get replaceablesHint =>
      'Mga maaring palitan. Maaring gumamit ng Regex. (Isa lamang sa bawat line). Nire-rekomendang ilagay ang mahahabang text and regex pattern sa umpisa ng listahan';

  @override
  String get caseSensitivityHint =>
      'I-enable ang case sensitivity para sa mga inilagay na texts';

  @override
  String get nonIso6392Hint =>
      'Nag i-indika ng hindi 639-2 Language Codes. Ang mga player na hindi sumu-suporta sa ISO 639-3\nLanguage Codes ay mag di-display ng ibang pangalan ng lengguwahe katulad ng \'und\' (Undetermined)';

  @override
  String get unsavedChanges => 'Hindi pa na-save';

  @override
  String get unsavedChangesHint =>
      'May mga ginawa kang pagbabago ng hindi pa na-save. Gusto mo bang i-save o i-discard ang mga ito.';

  @override
  String get requirements => 'Mga kinakailangan';

  @override
  String get missingTools => 'Mga nawawalang tool';

  @override
  String get scanResult => 'Resulta ng scan';

  @override
  String toolLocation(String toolName) {
    return 'Lokasyon ng $toolName';
  }

  @override
  String replacementPreview(String replacement) {
    String _temp0 = intl.Intl.selectLogic(replacement, {
      'remove_string': 'Tanggalin ang text',
      'replace_with_whitespace': 'Palitan ng whitespace',
      'other': '$replacement',
    });
    return '$_temp0';
  }

  @override
  String get checkUpdate => 'Mag-check ng update';

  @override
  String get yes => 'oo';

  @override
  String deleteItemConfirmation(String item) {
    return 'Magpatuloy na i-delete ang $item?';
  }

  @override
  String deleteItem(String item) {
    return 'I-delete ang $item';
  }

  @override
  String newVersionAvailable(String version) {
    return 'May bagong bersyo na available! $version';
  }

  @override
  String get youAreUsingLatestVersion =>
      'Ginagamit mo na ang pinakabagong bersyon';

  @override
  String trackExtraOptions(String trackType) {
    return 'Extrang opsyon sa $trackType';
  }

  @override
  String get include => 'Isama';

  @override
  String get removeChapters => 'I-remove ang Chapters';

  @override
  String get removeAttachments => 'I-remove ang Attachments';

  @override
  String get edit => 'I-edit';

  @override
  String get addAudios => 'Mag-add ng Audios';

  @override
  String get addSubtitles => 'Mag-add ng Subtitles';

  @override
  String get addChapters => 'Mag-add ng Chapters';

  @override
  String get addAttachments => 'Mag-add ng Attachments';

  @override
  String get resetAndUseDefault =>
      'I-reset at gamiting ang default path ng tool';

  @override
  String get sameAsOutput => 'Kapareho sa pangalan ng output file';

  @override
  String get textAlgorithmSubstitute =>
      'Kapalit na pantugmang algoritmo sa text';

  @override
  String get selectSubtitleLanguageToInclude =>
      'Piliin ang mga lengguwahe ng subtitle na isasama at pumili ng itatakdang default';

  @override
  String get selectAudioLanguageToInclude =>
      'Piliin ang mga lengguwahe ng audio na isasama at pumili ng itatakdang default';

  @override
  String get newModifiersAvailable => 'May bagong text modifiers na available!';

  @override
  String get modifiersUpdated =>
      'Ang mga text modifiers ng default profiles ay updated na!';

  @override
  String get newPatternsAvailable =>
      'May bagong season at episode patterns na available!';

  @override
  String get patternsUpdated =>
      'Updated na sa pinakabagong season at episode patterns!';

  @override
  String get close => 'Isara';

  @override
  String get setAsDefaultLanguage => 'Itakda bilang default na wika';

  @override
  String get mediaInfoToolInstruction =>
      'Ginagamit ng MKV Profile ang MediaInfo para basahin ang metadata ng mga file. I-configure ang MediaInfo sa Settings > Miscellaneous at piliin ang tamang 64-bit na MediaInfo.dll file.';

  @override
  String get mkvmergeToolInstruction =>
      'Ginagamit ng MKV Profile ang mkvmerge para gumawa at magbago ng mga media file. I-configure ang mkvmerge sa Settings > Miscellaneous at piliin ang mkvmerge.exe file.';

  @override
  String get scanNoVideosFound =>
      'Walang suportadong video file sa folder na ito.';

  @override
  String get scanDirectoryLimit =>
      'Naabot na ang limitasyon ng directory scan. Taasan ito sa Settings > Preferences para ma-scan ang folder na ito.';

  @override
  String get scanNoCorrelation =>
      'Hindi mapangkat ang mga file bilang pelikula o serye.';

  @override
  String get geminiSettingsTitle => 'Pagkilala ng file gamit ang Gemini';

  @override
  String get geminiSettingsDescription =>
      'I-paste ang Gemini API key mula sa Google AI Studio. Naka-save ang key sa Windows secure storage. Mga pangalan ng file at kaugnay na pangalan ng folder lamang ang ipapadala sa Gemini; hindi ia-upload ang mga nilalaman ng video.';

  @override
  String get geminiApiKeyLabel => 'Gemini API key';

  @override
  String get getGeminiApiKey => 'Kumuha ng key sa Google AI Studio';

  @override
  String get saveApiKey => 'I-save ang key';

  @override
  String get clearApiKey => 'Alisin ang key';

  @override
  String get apiKeySaved => 'Nai-save na ang API key.';

  @override
  String get apiKeyRemoved => 'Inalis na ang API key.';

  @override
  String get identifyWithGemini => 'Magmungkahi ng pagkilala gamit ang Gemini';

  @override
  String get reviewGeminiSuggestions => 'Suriin ang mga mungkahi ng Gemini';

  @override
  String get geminiReviewHint =>
      'Suriin o baguhin ang bawat mungkahi. Piliin ang mga row na ilalapat. Hindi papalitan ang mga pangalan ng file.';

  @override
  String get identifiedTitle => 'Pamagat ng pelikula o serye';

  @override
  String get seasonNumber => 'Season';

  @override
  String get episodeNumber => 'Episode';

  @override
  String get episodeTitle => 'Pamagat ng episode';

  @override
  String get confidence => 'Kumpiyansa';

  @override
  String get applySelected => 'Ilapat ang napili';

  @override
  String get selectAll => 'Piliin lahat';

  @override
  String get identifyingFiles => 'Pinapahanap kay Gemini ang mga file…';

  @override
  String geminiSuggestionFailed(Object error) {
    return 'Hindi makakuha ng mungkahi mula sa Gemini: $error';
  }

  @override
  String get geminiKeyRequired =>
      'Magdagdag muna ng Gemini API key sa Settings > Miscellaneous.';

  @override
  String get openAiSettingsTitle => 'Pagkilala ng file gamit ang OpenAI';

  @override
  String get openAiSettingsDescription =>
      'I-paste ang OpenAI API key. Naka-save ang key sa Windows secure storage. Mga pangalan ng file at kaugnay na pangalan ng folder lamang ang ipapadala sa OpenAI; hindi ia-upload ang mga nilalaman ng video.';

  @override
  String get openAiApiKeyLabel => 'OpenAI API key';

  @override
  String get getOpenAiApiKey => 'Kumuha ng key sa OpenAI platform';

  @override
  String get identifyWithOpenAi => 'Magmungkahi ng pagkilala gamit ang OpenAI';

  @override
  String get openAiKeyRequired =>
      'Magdagdag muna ng OpenAI API key sa Settings > Miscellaneous.';

  @override
  String aiSuggestionFailed(Object error) {
    return 'Hindi makakuha ng AI mungkahi: $error';
  }

  @override
  String noSubtitlesForSeasons(String seasons) {
    return 'Walang nahanap na subtitle para sa: $seasons';
  }
}
