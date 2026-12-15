import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fil.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fil'),
  ];

  /// No description provided for @movie.
  ///
  /// In en, this message translates to:
  /// **'Movie'**
  String get movie;

  /// No description provided for @series.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get series;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @outputs.
  ///
  /// In en, this message translates to:
  /// **'Outputs'**
  String get outputs;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @folder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get folder;

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @embedded.
  ///
  /// In en, this message translates to:
  /// **'Embedded'**
  String get embedded;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @timeStamp.
  ///
  /// In en, this message translates to:
  /// **'Timestamp'**
  String get timeStamp;

  /// No description provided for @contentPreview.
  ///
  /// In en, this message translates to:
  /// **'Content preview'**
  String get contentPreview;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audio;

  /// No description provided for @audios.
  ///
  /// In en, this message translates to:
  /// **'Audios'**
  String get audios;

  /// No description provided for @subtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get subtitle;

  /// No description provided for @subtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get subtitles;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @chapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chapters;

  /// No description provided for @entries.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get entries;

  /// No description provided for @attachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get attachment;

  /// No description provided for @attachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get attachments;

  /// No description provided for @source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get source;

  /// No description provided for @folderTitle.
  ///
  /// In en, this message translates to:
  /// **'Folder title'**
  String get folderTitle;

  /// Empty error hint by type
  ///
  /// In en, this message translates to:
  /// **'{itemType} name cannot be empty'**
  String itemNameCantBeEmpty(String itemType);

  /// Invalid character error hint by type
  ///
  /// In en, this message translates to:
  /// **'{itemType} name contains invalid characters'**
  String itemNameContainInvalid(String itemType);

  /// No description provided for @outputFileTitle.
  ///
  /// In en, this message translates to:
  /// **'Output file title'**
  String get outputFileTitle;

  /// No description provided for @trackTitle.
  ///
  /// In en, this message translates to:
  /// **'Track title'**
  String get trackTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @extraOptions.
  ///
  /// In en, this message translates to:
  /// **'Extra options'**
  String get extraOptions;

  /// No description provided for @extraOptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Use variable %id% for track id'**
  String get extraOptionsHint;

  /// No description provided for @copyCommandHint.
  ///
  /// In en, this message translates to:
  /// **'Copy mkvmerge command'**
  String get copyCommandHint;

  /// No description provided for @copiedHint.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard!'**
  String get copiedHint;

  /// No description provided for @include_description.
  ///
  /// In en, this message translates to:
  /// **'Enable to include this item in the muxing process.'**
  String get include_description;

  /// Track flag descriptions by flag
  ///
  /// In en, this message translates to:
  /// **'{flag, select, enabled {Enable to set the enabled flag on this item.\nUsually a flag on tracks that will only be considered for playback by media players.} default {Enable to set the default flag on this item.\nUsually a flag on tracks that is automatically chosen by the media player unless the user overrides it.} original_language {Enable to set the original language flag on this item.\nUsually a flag on Audio and Subtitle tracks that are the same with the content origin\'s language.} forced {Enable to set the forced flag on this item.\nThis flag can be used on Subtitle tracks that only has translations for the non-native language spoken in content\'s scenes.\nUsually a flag for Subtitle tracks that forces itself to be played on any media player that supports it.} commentary {Enable to set the commentary flag on this item.\nUsually a flag on Audio and Subtitle tracks that has the commentary of individuals/groups who worked on that content.} hearing_impaired {Enable to set the hearing impaired (SDH) flag on this item.\nUsually a flag on Subtitle tracks that has descriptions to auditory information from the content.} visual_impaired {Enable to set the visual impaired (AD) flag on this item.\nUsually a flag on Audio tracks that narrates the content\'s scenes.} text_description {Enable to set the text description (TD) flag on this item.\nUsually a flag on Subtitle tracks for the Audio tracks that narrates the content\'s scenes.} other {}}'**
  String flag_descriptions(String flag);

  /// No description provided for @remove_chapters_description.
  ///
  /// In en, this message translates to:
  /// **'Enable to remove all of the embedded chapters.\nChapters is usually found in mkv files and can be hand generated on a chapter editor or muxed using a chapter file.'**
  String get remove_chapters_description;

  /// No description provided for @remove_attachments_description.
  ///
  /// In en, this message translates to:
  /// **'Enable to remove all of the embedded attachments.\nAttachments is usually found in mkv files with custom image poster thumbnail and rarely on ass/ssa subtitles with non-embedded font on itself.'**
  String get remove_attachments_description;

  /// No description provided for @documentation.
  ///
  /// In en, this message translates to:
  /// **'documentation'**
  String get documentation;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @profiles.
  ///
  /// In en, this message translates to:
  /// **'Profiles'**
  String get profiles;

  /// No description provided for @dropFoldersHere.
  ///
  /// In en, this message translates to:
  /// **'Drop folders here'**
  String get dropFoldersHere;

  /// No description provided for @selectFromList.
  ///
  /// In en, this message translates to:
  /// **'Select from list'**
  String get selectFromList;

  /// No description provided for @addFolder.
  ///
  /// In en, this message translates to:
  /// **'Add folder'**
  String get addFolder;

  /// No description provided for @removeAll.
  ///
  /// In en, this message translates to:
  /// **'Remove all'**
  String get removeAll;

  /// No description provided for @addToQueue.
  ///
  /// In en, this message translates to:
  /// **'Add to queue'**
  String get addToQueue;

  /// No description provided for @startTasks.
  ///
  /// In en, this message translates to:
  /// **'Start tasks'**
  String get startTasks;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @progess.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progess;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @taskStatus.
  ///
  /// In en, this message translates to:
  /// **'{status, select, completed {Completed} error {Error} other {}}'**
  String taskStatus(String status);

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @directoryScanLimit.
  ///
  /// In en, this message translates to:
  /// **'Directory scan limit'**
  String get directoryScanLimit;

  /// No description provided for @maxActiveProcess.
  ///
  /// In en, this message translates to:
  /// **'Maximum active processes'**
  String get maxActiveProcess;

  /// No description provided for @maxActiveProcessHint.
  ///
  /// In en, this message translates to:
  /// **'Recommended value is 1. MKVMerge is not CPU intensive.\nIts bound to bandwidth of storage/networking devices and RAM. Running in parallel is not beneficial at all.'**
  String get maxActiveProcessHint;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @createNewProfile.
  ///
  /// In en, this message translates to:
  /// **'Create new profile'**
  String get createNewProfile;

  /// No description provided for @template.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get template;

  /// No description provided for @okay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okay;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @continueStr.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueStr;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// Available variables by type
  ///
  /// In en, this message translates to:
  /// **'Availble {templateType} title variables'**
  String availableVariables(String templateType);

  /// Title template by type
  ///
  /// In en, this message translates to:
  /// **'{templateType} title template'**
  String titleTemplate(String templateType);

  /// No description provided for @showTitleNote.
  ///
  /// In en, this message translates to:
  /// **'This will apply to the show\'s folder title'**
  String get showTitleNote;

  /// No description provided for @videoTitleNote.
  ///
  /// In en, this message translates to:
  /// **'This will apply to the video file title and video track title'**
  String get videoTitleNote;

  /// No description provided for @audioTitleNote.
  ///
  /// In en, this message translates to:
  /// **'This will apply to the audio track title'**
  String get audioTitleNote;

  /// No description provided for @subtitleTitleNote.
  ///
  /// In en, this message translates to:
  /// **'This will apply to the subtitle track title'**
  String get subtitleTitleNote;

  /// No description provided for @languages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languages;

  /// No description provided for @selectedLanguages.
  ///
  /// In en, this message translates to:
  /// **'Selected languages'**
  String get selectedLanguages;

  /// No description provided for @selectTrackFlagsAndReorder.
  ///
  /// In en, this message translates to:
  /// **'Select track flags and reorder which will set the Default flag based on order fallbacks'**
  String get selectTrackFlagsAndReorder;

  /// No description provided for @flags.
  ///
  /// In en, this message translates to:
  /// **'Flags'**
  String get flags;

  /// No description provided for @selectedFlags.
  ///
  /// In en, this message translates to:
  /// **'Selected flags'**
  String get selectedFlags;

  /// No description provided for @replaceTexts.
  ///
  /// In en, this message translates to:
  /// **'Replace texts with custom replacement'**
  String get replaceTexts;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @useFolderNameAsSource.
  ///
  /// In en, this message translates to:
  /// **'Use folder name as source title (Recommended).\nOtherwise it will use the first video file\'s name as a source title of the show'**
  String get useFolderNameAsSource;

  /// No description provided for @personalization.
  ///
  /// In en, this message translates to:
  /// **'Personalization'**
  String get personalization;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @accent.
  ///
  /// In en, this message translates to:
  /// **'Accent'**
  String get accent;

  /// No description provided for @mode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @misc.
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous'**
  String get misc;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tools;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'App name'**
  String get appName;

  /// No description provided for @appDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically manage and mux series or movie files to the common conventions used by media players and media servers. The GUI is intentionally made simple and is designed for least user interactions by implementing per profile configuration to manage files and generate a command to be used on muxing process.'**
  String get appDescription;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @build.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get build;

  /// Tool found by toolName
  ///
  /// In en, this message translates to:
  /// **'{toolName} is found and is ready for use'**
  String toolFound(String toolName);

  /// Tool not found by toolName
  ///
  /// In en, this message translates to:
  /// **'{toolName} is not found or the specified file is incorrect, the app will not work with wrong tools.'**
  String toolNotFound(String toolName);

  /// Tool cannot change by toolName
  ///
  /// In en, this message translates to:
  /// **'Cannot change {toolName} while being used'**
  String toolCannotChange(String toolName);

  /// Browse tool by toolName
  ///
  /// In en, this message translates to:
  /// **'Browse the file for {toolName}.'**
  String toolBrowse(String toolName);

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Profile name'**
  String get profileName;

  /// No description provided for @nameCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be empty'**
  String get nameCannotBeEmpty;

  /// No description provided for @textModifier.
  ///
  /// In en, this message translates to:
  /// **'Text Modifier'**
  String get textModifier;

  /// No description provided for @replacementHint.
  ///
  /// In en, this message translates to:
  /// **'Replacement. Regex is allowed. (Single entry)'**
  String get replacementHint;

  /// No description provided for @replaceablesHint.
  ///
  /// In en, this message translates to:
  /// **'Replaceables. Regex is allowed. (Entry per line).\nRecommended to put longer text and longer regex pattern at the start of the list'**
  String get replaceablesHint;

  /// No description provided for @caseSensitivityHint.
  ///
  /// In en, this message translates to:
  /// **'Enable case sensitivity for the specified texts.'**
  String get caseSensitivityHint;

  /// No description provided for @nonIso6392Hint.
  ///
  /// In en, this message translates to:
  /// **'Indicates Non ISO 639-2 Language Codes. Players that do not support ISO 639-3\nLanguage Codes will display different language name such as \'und\' (Undetermined)'**
  String get nonIso6392Hint;

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsavedChanges;

  /// No description provided for @unsavedChangesHint.
  ///
  /// In en, this message translates to:
  /// **'You have made some changes without saving. Do you want to save or discard them?'**
  String get unsavedChangesHint;

  /// No description provided for @requirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get requirements;

  /// No description provided for @missingTools.
  ///
  /// In en, this message translates to:
  /// **'Missing tools'**
  String get missingTools;

  /// No description provided for @scanResult.
  ///
  /// In en, this message translates to:
  /// **'Scan result'**
  String get scanResult;

  /// Tool location by toolName
  ///
  /// In en, this message translates to:
  /// **'{toolName} location'**
  String toolLocation(String toolName);

  /// Replacement preview by replacement
  ///
  /// In en, this message translates to:
  /// **'{replacement, select, remove_string {Remove text} replace_with_whitespace {Replace with whitespace} other {{replacement}}}'**
  String replacementPreview(String replacement);

  /// No description provided for @checkUpdate.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get checkUpdate;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// Delete confirmation by item
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {item}?'**
  String deleteItemConfirmation(String item);

  /// Delete by item
  ///
  /// In en, this message translates to:
  /// **'Delete {item}'**
  String deleteItem(String item);

  /// New version by version
  ///
  /// In en, this message translates to:
  /// **'New version available! {version}'**
  String newVersionAvailable(String version);

  /// No description provided for @youAreUsingLatestVersion.
  ///
  /// In en, this message translates to:
  /// **'You are using the latest version'**
  String get youAreUsingLatestVersion;

  /// Extra options by type
  ///
  /// In en, this message translates to:
  /// **'{trackType} extra options'**
  String trackExtraOptions(String trackType);

  /// No description provided for @include.
  ///
  /// In en, this message translates to:
  /// **'Include'**
  String get include;

  /// No description provided for @removeChapters.
  ///
  /// In en, this message translates to:
  /// **'Remove Chapters'**
  String get removeChapters;

  /// No description provided for @removeAttachments.
  ///
  /// In en, this message translates to:
  /// **'Remove Attachments'**
  String get removeAttachments;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @addAudios.
  ///
  /// In en, this message translates to:
  /// **'Add Audios'**
  String get addAudios;

  /// No description provided for @addSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Add Subtitles'**
  String get addSubtitles;

  /// No description provided for @addChapters.
  ///
  /// In en, this message translates to:
  /// **'Add Chapters'**
  String get addChapters;

  /// No description provided for @addAttachments.
  ///
  /// In en, this message translates to:
  /// **'Add Attachments'**
  String get addAttachments;

  /// No description provided for @resetAndUseDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset and use the default tool path'**
  String get resetAndUseDefault;

  /// No description provided for @sameAsOutput.
  ///
  /// In en, this message translates to:
  /// **'Same as output file title'**
  String get sameAsOutput;

  /// No description provided for @textAlgorithmSubstitute.
  ///
  /// In en, this message translates to:
  /// **'Text matching substitute algorithm'**
  String get textAlgorithmSubstitute;

  /// No description provided for @selectSubtitleLanguageToInclude.
  ///
  /// In en, this message translates to:
  /// **'Select subtitle languages to include and choose to set as default'**
  String get selectSubtitleLanguageToInclude;

  /// No description provided for @selectAudioLanguageToInclude.
  ///
  /// In en, this message translates to:
  /// **'Select audio languages to include and choose to set as default'**
  String get selectAudioLanguageToInclude;

  /// No description provided for @newModifiersAvailable.
  ///
  /// In en, this message translates to:
  /// **'New text modifiers available!'**
  String get newModifiersAvailable;

  /// No description provided for @modifiersUpdated.
  ///
  /// In en, this message translates to:
  /// **'Default profiles\' text modifiers are updated to latest!'**
  String get modifiersUpdated;

  /// No description provided for @newPatternsAvailable.
  ///
  /// In en, this message translates to:
  /// **'New season and episode patterns are available!'**
  String get newPatternsAvailable;

  /// No description provided for @patternsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Season and episode patterns are updated to latest!'**
  String get patternsUpdated;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @setAsDefaultLanguage.
  ///
  /// In en, this message translates to:
  /// **'Set as default language'**
  String get setAsDefaultLanguage;

  /// No description provided for @mediaInfoToolInstruction.
  ///
  /// In en, this message translates to:
  /// **'MKV Profile uses MediaInfo to read file metadata. Configure MediaInfo in Settings > Miscellaneous and select the correct 64-bit MediaInfo.dll file.'**
  String get mediaInfoToolInstruction;

  /// No description provided for @mkvmergeToolInstruction.
  ///
  /// In en, this message translates to:
  /// **'MKV Profile uses mkvmerge to create and modify media files. Configure mkvmerge in Settings > Miscellaneous and select the mkvmerge.exe file.'**
  String get mkvmergeToolInstruction;

  /// No description provided for @scanNoVideosFound.
  ///
  /// In en, this message translates to:
  /// **'No supported video files were found in this folder.'**
  String get scanNoVideosFound;

  /// No description provided for @scanDirectoryLimit.
  ///
  /// In en, this message translates to:
  /// **'The directory scan limit was reached. Increase it in Settings > Preferences to scan this folder.'**
  String get scanDirectoryLimit;

  /// No description provided for @scanNoCorrelation.
  ///
  /// In en, this message translates to:
  /// **'The files could not be grouped into a movie or series.'**
  String get scanNoCorrelation;

  /// No description provided for @geminiSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Gemini file identification'**
  String get geminiSettingsTitle;

  /// No description provided for @geminiSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Paste your Gemini API key from Google AI Studio. The key is stored in Windows secure storage. Only file names and relative folder names are sent to Gemini; video contents are never uploaded.'**
  String get geminiSettingsDescription;

  /// No description provided for @geminiApiKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'Gemini API key'**
  String get geminiApiKeyLabel;

  /// No description provided for @getGeminiApiKey.
  ///
  /// In en, this message translates to:
  /// **'Get a key from Google AI Studio'**
  String get getGeminiApiKey;

  /// No description provided for @saveApiKey.
  ///
  /// In en, this message translates to:
  /// **'Save key'**
  String get saveApiKey;

  /// No description provided for @clearApiKey.
  ///
  /// In en, this message translates to:
  /// **'Remove key'**
  String get clearApiKey;

  /// No description provided for @apiKeySaved.
  ///
  /// In en, this message translates to:
  /// **'API key saved.'**
  String get apiKeySaved;

  /// No description provided for @apiKeyRemoved.
  ///
  /// In en, this message translates to:
  /// **'API key removed.'**
  String get apiKeyRemoved;

  /// No description provided for @identifyWithGemini.
  ///
  /// In en, this message translates to:
  /// **'Suggest identification with Gemini'**
  String get identifyWithGemini;

  /// No description provided for @reviewGeminiSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Review Gemini suggestions'**
  String get reviewGeminiSuggestions;

  /// No description provided for @geminiReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Review or edit each suggestion. Select the rows to apply. File names will not be changed.'**
  String get geminiReviewHint;

  /// No description provided for @identifiedTitle.
  ///
  /// In en, this message translates to:
  /// **'Movie or series title'**
  String get identifiedTitle;

  /// No description provided for @seasonNumber.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get seasonNumber;

  /// No description provided for @episodeNumber.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get episodeNumber;

  /// No description provided for @episodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Episode title'**
  String get episodeTitle;

  /// No description provided for @confidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get confidence;

  /// No description provided for @applySelected.
  ///
  /// In en, this message translates to:
  /// **'Apply selected'**
  String get applySelected;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @identifyingFiles.
  ///
  /// In en, this message translates to:
  /// **'Asking Gemini to identify files…'**
  String get identifyingFiles;

  /// No description provided for @geminiSuggestionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not get Gemini suggestions: {error}'**
  String geminiSuggestionFailed(Object error);

  /// No description provided for @geminiKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Add a Gemini API key in Settings > Miscellaneous first.'**
  String get geminiKeyRequired;

  /// No description provided for @openAiSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'OpenAI file identification'**
  String get openAiSettingsTitle;

  /// No description provided for @openAiSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Paste your OpenAI API key. The key is stored in Windows secure storage. Only file names and relative folder names are sent to OpenAI; video contents are never uploaded.'**
  String get openAiSettingsDescription;

  /// No description provided for @openAiApiKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'OpenAI API key'**
  String get openAiApiKeyLabel;

  /// No description provided for @getOpenAiApiKey.
  ///
  /// In en, this message translates to:
  /// **'Get a key from the OpenAI platform'**
  String get getOpenAiApiKey;

  /// No description provided for @identifyWithOpenAi.
  ///
  /// In en, this message translates to:
  /// **'Suggest identification with OpenAI'**
  String get identifyWithOpenAi;

  /// No description provided for @openAiKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Add an OpenAI API key in Settings > Miscellaneous first.'**
  String get openAiKeyRequired;

  /// No description provided for @aiSuggestionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not get AI suggestions: {error}'**
  String aiSuggestionFailed(Object error);

  /// No description provided for @noSubtitlesForSeasons.
  ///
  /// In en, this message translates to:
  /// **'No subtitles were found for: {seasons}'**
  String noSubtitlesForSeasons(String seasons);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fil'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fil':
      return AppLocalizationsFil();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
