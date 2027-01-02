// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get otherImageCache => 'Other image cache';

  @override
  String get avatarCache => 'Avatar cache';

  @override
  String get keepAvatarCache => 'Exclude avatar cache from automatic cleanup';

  @override
  String get discover => 'Discover';

  @override
  String get quickMenu => 'Quick menu';

  @override
  String get customize => 'Customize';

  @override
  String get quickMenuCustomize => 'Customize quick menu';

  @override
  String get quickMenuEmpty => 'No quick entries selected yet';

  @override
  String get quickMenuPickerHint => 'Choose the entries to show on Discover';

  @override
  String get restoreDefault => 'Restore defaults';

  @override
  String get favorites => 'Favorites';

  @override
  String get settings => 'Settings';

  @override
  String get more => 'More';

  @override
  String get showWindow => 'Show window';

  @override
  String get hideWindow => 'Hide window';

  @override
  String get exit => 'Exit';

  @override
  String get login => 'Log in';

  @override
  String get mobilePhoneLoginTip =>
      'Log in on the web page, then tap the button in the top-right corner to close it';

  @override
  String get desktopLoginTip =>
      'Tapping the button below opens your local Chrome or Chromium. Sign in there manually; the app detects success and closes the browser automatically';

  @override
  String get chromePath => 'Chrome or Chromium location:';

  @override
  String get chromeNotFound => 'Chrome or Chromium not found';

  @override
  String get author => 'Author';

  @override
  String get translator => 'Translator';

  @override
  String get status => 'Status';

  @override
  String get originalBook => 'Original';

  @override
  String get lastUpdated => 'Last updated';

  @override
  String get brief => 'Synopsis';

  @override
  String get errorTip => 'Something went wrong';

  @override
  String get errorNetwork =>
      'Network error. Check your connection and try again';

  @override
  String get errorTimeout => 'Request timed out. Try again later';

  @override
  String get errorUnauthorized => 'Session expired. Please log in again';

  @override
  String get errorForbidden => 'No permission';

  @override
  String get errorCloudflareChallenge =>
      'The site requires a security check. Complete it and try again';

  @override
  String get cloudflareVerifyTitle => 'Security check';

  @override
  String get cloudflareVerifyHint =>
      'Complete the Cloudflare check below. This page closes automatically when it passes';

  @override
  String get cloudflareNoticeBody =>
      'The site requires a security check, so message checks are paused. Open the app to complete it';

  @override
  String get errorNotFound => 'Content not found or removed';

  @override
  String get errorServer => 'Server error. Try again later';

  @override
  String errorMaintenance(int minutes) {
    return 'Mashiro is grooming her fur, just $minutes more min to go';
  }

  @override
  String errorWithStatus(int code, String message) {
    return '$message (HTTP $code)';
  }

  @override
  String get errorParse =>
      'Failed to parse the page; the site may have changed';

  @override
  String get errorUnknown => 'Unexpected error. Try again later';

  @override
  String get previousPage => 'Previous';

  @override
  String get nextPage => 'Next';

  @override
  String get menu => 'Menu';

  @override
  String get detail => 'Details';

  @override
  String get noContentMessage => '- Nothing here -';

  @override
  String get noMoreContentTip => 'That\'s all';

  @override
  String levelLimitMessage(Object level) {
    return 'Requires level $level or above';
  }

  @override
  String levelLimitAndCostMessage(Object cost, Object level) {
    return 'Requires level $level or above and costs ${cost}G';
  }

  @override
  String get easyRefreshDragText => 'Pull to refresh';

  @override
  String get easyRefreshArmedText => 'Release to refresh';

  @override
  String get easyRefreshReadyText => 'Refreshing...';

  @override
  String get easyRefreshProcessingText => 'Refreshing...';

  @override
  String get easyRefreshProcessedText => 'Refreshed';

  @override
  String get easyRefreshNoMoreText => 'No more';

  @override
  String get easyRefreshFailedText => 'Refresh failed';

  @override
  String get easyRefreshMessageText => 'Last refreshed: %T';

  @override
  String get easyRefreshFooterDragText => 'Pull up to load more';

  @override
  String get easyRefreshFooterArmedText => 'Release to load more';

  @override
  String get easyRefreshFooterReadyText => 'Loading...';

  @override
  String get easyRefreshFooterProcessingText => 'Loading...';

  @override
  String get easyRefreshFooterProcessedText => 'Loaded';

  @override
  String get easyRefreshFooterNoMoreText => 'No more';

  @override
  String get easyRefreshFooterFailedText => 'Load failed';

  @override
  String get easyRefreshFooterMessageText => 'Last loaded: %T';

  @override
  String get startReading => 'Start reading';

  @override
  String costMessage(Object cost) {
    return 'Buying this chapter costs ${cost}G';
  }

  @override
  String get pay => 'Pay';

  @override
  String get isPaying => 'Paying...';

  @override
  String get coin => 'Coins';

  @override
  String get fan => 'Fans';

  @override
  String get id => 'ID';

  @override
  String get signIn => 'Check in';

  @override
  String get hasSignedIn => 'Checked in today';

  @override
  String get license => 'Open-source licenses';

  @override
  String get close => 'Close';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get themeMode => 'Theme mode';

  @override
  String get lightMode => 'Light';

  @override
  String get dartMode => 'Dark';

  @override
  String get systemMode => 'Follow system';

  @override
  String get themeColor => 'Theme color';

  @override
  String get primaryColor => 'Palette';

  @override
  String get wheelColor => 'Custom';

  @override
  String get reset => 'Reset';

  @override
  String get collapse => 'Collapse';

  @override
  String get expand => 'Expand';

  @override
  String get logout => 'Log out';

  @override
  String get logoutPrompt =>
      'Local data will be cleared, including login state and reading history. Log out?';

  @override
  String get about => 'About';

  @override
  String get currentVersion => 'Current version';

  @override
  String get projectHomepage => 'Project';

  @override
  String get websiteHomepage => 'Website';

  @override
  String get copied => 'Copied';

  @override
  String get fontSize => 'Text size';

  @override
  String get switchAccounts => 'Switch account';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get readerPaper => 'Background';

  @override
  String get readerPaperTheme => 'Theme';

  @override
  String get readerPaperColor => 'Solid color';

  @override
  String get readerPaperBuiltin => 'Built-in background';

  @override
  String get readerPaperImage => 'Custom image';

  @override
  String get readerPaperPickImage => 'Choose image';

  @override
  String get readerPaperFitCrop => 'Crop to fill';

  @override
  String get readerPaperFitContain => 'Fit whole image';

  @override
  String get readerPaperFitStretch => 'Stretch to fill';

  @override
  String get readerPaperLetterbox => 'Letterbox color';

  @override
  String get readerPaperBlur => 'Image blur';

  @override
  String get readerPaperGrayscale => 'Grayscale';

  @override
  String get readerPaperDark => 'Dark background';

  @override
  String get readerPaperVineYellow => 'Vine yellow parchment';

  @override
  String get readerTextColorAuto => 'Text color follows background';

  @override
  String get readerDirection => 'Reading direction';

  @override
  String get readerDirectionVertical => 'Vertical scroll';

  @override
  String get readerDirectionLtr => 'Horizontal (left to right)';

  @override
  String get readerDirectionRtl => 'Horizontal (right to left)';

  @override
  String get readerDirectionPerNovel => 'Apply to this novel only';

  @override
  String get readerDirectionPerNovelHint =>
      'Other novels keep using the global setting';

  @override
  String get autoNextChapter => 'Continuous chapters';

  @override
  String get autoNextChapterHint =>
      'Flip past the end of a chapter to open the next one';

  @override
  String get noPreviousChapter => 'This is the first chapter';

  @override
  String get noNextChapter => 'This is the last chapter';

  @override
  String get readerMarginHorizontal => 'Horizontal margin';

  @override
  String get volumeKeysPageTurn => 'Volume key paging';

  @override
  String get volumeKeysPageTurnHint =>
      'Use volume keys to turn pages while reading';

  @override
  String get readerShowOriginalBlank => 'Show original blank lines';

  @override
  String get readerShowOriginalBlankHint =>
      'Keep the blank lines between paragraphs from the original (hidden by default)';

  @override
  String get readerFirstLineIndent => 'First-line indent';

  @override
  String get readerFirstLineIndentHint =>
      'Indent the first line of paragraphs; paragraphs that already start with spaces are kept as-is';

  @override
  String get readerSettings => 'Reading settings';

  @override
  String get zhVariant => 'Chinese variant';

  @override
  String get zhVariantHint =>
      'Only readable content (titles, chapters, brief) is converted; UI text is unchanged';

  @override
  String get zhVariantNone => 'No conversion';

  @override
  String get zhVariantSimplified => 'Convert all to Simplified';

  @override
  String get zhVariantTraditional => 'Convert all to Traditional';

  @override
  String get novelBriefLinkInApp => 'Open links in app';

  @override
  String get novelBriefLinkInAppHint =>
      'When off, links in the synopsis and reader open in the system browser';

  @override
  String get settingsHideR17 => 'Hide R17 works';

  @override
  String get settingsHideR17Hint => 'Hide novels tagged R17 from lists';

  @override
  String get readerShowChapterActions => 'Floating reader actions';

  @override
  String get readerShowChapterActionsHint =>
      'Show like / share / reward above the bottom bar when it is shown';

  @override
  String get readerAllowTextSelection => 'Long-press to copy';

  @override
  String get readerAllowTextSelectionHint =>
      'Long-press the text to select and copy';

  @override
  String get readerLongPressImage => 'Long-press image for full screen';

  @override
  String get readerLongPressImageHint =>
      'When off, tap an image to open it full screen';

  @override
  String get readerMarginVertical => 'Vertical margin';

  @override
  String get addAnAccount => 'Add account';

  @override
  String get novelComments => 'Novel comments';

  @override
  String get chapterComments => 'Chapter comments';

  @override
  String get reply => 'Reply';

  @override
  String viewMoreReplies(Object count) {
    return 'View more replies ($count)';
  }

  @override
  String get jumpTo => 'Jump to';

  @override
  String get theme => 'Theme';

  @override
  String get logs => 'Logs';

  @override
  String get copyLogs => 'Copy logs';

  @override
  String get clearLogs => 'Clear logs';

  @override
  String get logsCleared => 'Logs cleared';

  @override
  String get noLogs => 'No logs yet';

  @override
  String get logsCurrentRun => 'This run';

  @override
  String get logsHistory => 'History';

  @override
  String logsSelectedCount(Object count) {
    return '$count selected';
  }

  @override
  String get selectAllLogs => 'Select all';

  @override
  String get deleteLogs => 'Delete';

  @override
  String deleteLogsConfirm(Object count) {
    return 'Delete logs of $count day(s)?';
  }

  @override
  String get shareLogs => 'Share';

  @override
  String get exportLogs => 'Export';

  @override
  String get clearAllLogs => 'Clear all logs';

  @override
  String get clearAllLogsConfirm =>
      'History and this run\'s logs will be deleted permanently. Continue?';

  @override
  String get noHistoryLogs => 'No history logs';

  @override
  String get logsDeleted => 'Selected logs deleted';

  @override
  String get logFileSubject => 'Masiro logs';

  @override
  String get logSaved => 'Logs saved';

  @override
  String get searchHint => 'Search novels';

  @override
  String get initialPage => 'Start page';

  @override
  String get initialPageHint => 'Saved. Takes effect next launch';

  @override
  String get hexColor => 'Color code';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Follow system';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageZhHant => '繁體中文';

  @override
  String get languageEn => 'English';

  @override
  String get filterOptions => 'Filters';

  @override
  String get filterAll => 'All';

  @override
  String get translatedWork => 'Translated';

  @override
  String get sortBy => 'Sort by';

  @override
  String get tagFilter => 'Tags';

  @override
  String get dumpFilterForm => 'Dump filter form (debug)';

  @override
  String get dumpRecentUpdates => 'Dump recent updates (debug)';

  @override
  String dumpFilterFormDone(Object count) {
    return 'Dumped $count items, see logs';
  }

  @override
  String get dumpHomeSections => 'Dump home sections (debug)';

  @override
  String get announcement => 'Announcements';

  @override
  String get novelRecommendation => 'Recommendations';

  @override
  String get searchHistory => 'Search history';

  @override
  String get clearAll => 'Clear all';

  @override
  String get seeMore => 'See more';

  @override
  String get forumRecommendation => 'Forum picks';

  @override
  String get dumpCollectProbe => 'Dump collect/random endpoints (debug)';

  @override
  String get dumpProbe => 'Safe endpoint probe (debug)';

  @override
  String get randomRecommendation => 'Random';

  @override
  String get refresh => 'Refresh';

  @override
  String get dumpCollectForm => 'Dump collect form (debug)';

  @override
  String get operationFailed => 'Action failed, please retry';

  @override
  String get homeRefreshInterval => 'Home refresh interval';

  @override
  String get never => 'Never';

  @override
  String get immediately => 'Every time';

  @override
  String everyMinutes(Object minutes) {
    return 'Every $minutes min';
  }

  @override
  String get saved => 'Saved';

  @override
  String get refreshed => 'Refreshed';

  @override
  String get rememberHomeTab => 'Remember home tab';

  @override
  String get rememberHomeTabHint => 'Stay on the last sub-tab when returning';

  @override
  String get continueReading => 'Last read';

  @override
  String autoSignInDone(Object count) {
    return 'Signed in $count accounts';
  }

  @override
  String get alreadySignedIn => 'Already checked in today';

  @override
  String get signInNothingToDo => 'No account to sign in';

  @override
  String get history => 'History';

  @override
  String get clearHistory => 'Clear history';

  @override
  String get autoSignIn => 'Auto sign-in';

  @override
  String get autoSignInDescription =>
      'Sign in all logged-in accounts once per day';

  @override
  String get checkUpdate => 'Check for updates';

  @override
  String get autoCheckUpdate => 'Auto check for updates';

  @override
  String get updateAvailable => 'Update available';

  @override
  String get newVersion => 'New version';

  @override
  String get download => 'Download';

  @override
  String get chapterDownloaded => 'Downloaded';

  @override
  String get latestVersion => 'You are on the latest version';

  @override
  String get noReleaseYet => 'No release published yet';

  @override
  String get reduceMotion => 'Reduce motion';

  @override
  String get einkNoticeTitle => 'Reduce motion is on';

  @override
  String get einkNoticeBody =>
      'This device looks like an e-reader, so Reduce motion was turned on automatically.';

  @override
  String get reduceMotionDescription =>
      'Turn off page transitions, page-turn and toolbar animations, and switch reading to left-to-right pages';

  @override
  String get doubleBackToExit => 'Double back to exit';

  @override
  String get doubleBackToExitDescription =>
      'Press back twice quickly to exit the app';

  @override
  String get pressAgainToExit => 'Press back again to exit';

  @override
  String get restoreHomeTabOnLaunch => 'Restore last tab on launch';

  @override
  String get restoreHomeTabOnLaunchHint =>
      'When off, the app always starts on the first tab';

  @override
  String get backupTitle => 'Backup & restore';

  @override
  String get backupExport => 'Export backup';

  @override
  String get backupExportHint =>
      'Export accounts, settings, reading progress and custom backgrounds as a .zip';

  @override
  String get backupImport => 'Import backup';

  @override
  String get backupImportHint =>
      'Choose a backup file (.zip) and enter the password';

  @override
  String get backupShareAccount => 'Share current account';

  @override
  String get backupShareAccountHint =>
      'Export only the signed-in account (encrypted)';

  @override
  String get backupPassword => 'Set password';

  @override
  String get backupPasswordHint => 'Backup password (min 4 chars)';

  @override
  String get backupContentHint => 'Paste backup content';

  @override
  String get backupActivated => 'Backup restored, account is ready';

  @override
  String backupImported(Object count) {
    return 'Restored $count accounts';
  }

  @override
  String get backupNoAccount => 'No signed-in account';

  @override
  String get backupFailed => 'Backup operation failed';

  @override
  String get backupSaveFile => 'Save as file';

  @override
  String get backupPickFile => 'Pick backup file';

  @override
  String get backupSaved => 'Backup saved';

  @override
  String get backupNotice =>
      'The backup is a zip containing account cookies, reading progress, custom backgrounds and the WebDAV configuration. Keep it safe; restart the app after importing.';

  @override
  String get probeCommentEditor =>
      'Probe comment editor (emoji/@/image) (debug)';

  @override
  String get comment => 'Comment';

  @override
  String get commentBold => 'Bold';

  @override
  String get commentStrike => 'Strikethrough';

  @override
  String get commentQuote => 'Quote';

  @override
  String get commentLink => 'Link';

  @override
  String get commentLinkText => 'Link text';

  @override
  String get commentLinkInsert => 'Insert';

  @override
  String get commentEmoji => 'Emoji';

  @override
  String get commentMention => '@User';

  @override
  String get commentPreview => 'Preview';

  @override
  String get commentImage => 'Image';

  @override
  String get commentImageHint => 'Image link';

  @override
  String get commentImageByUrl => 'Image URL';

  @override
  String get commentImageUpload => 'Upload image';

  @override
  String get commentImageUploadHint => '5G per image';

  @override
  String get commentImageUploadFailed => 'Image upload failed';

  @override
  String get commentMentionHint => 'Search user name';

  @override
  String get commentMentionEmpty => 'No user found';

  @override
  String get commentDelete => 'Delete comment';

  @override
  String get commentDeleted => 'Deleted';

  @override
  String get commentDeleteFailed => 'Delete failed, please retry';

  @override
  String get commentReport => 'Report';

  @override
  String get commentReportReason => 'Report reason';

  @override
  String get commentReportEmpty => 'Reason cannot be empty';

  @override
  String get commentReported => 'Reported';

  @override
  String get commentReportFailed => 'Report failed, please retry';

  @override
  String get send => 'Send';

  @override
  String get commentInputHint => 'Say something…';

  @override
  String get commentEmpty => 'Comment cannot be empty';

  @override
  String get commentFailed => 'Comment failed, please retry';

  @override
  String get commentPosted => 'Comment posted';

  @override
  String get reward => 'Reward';

  @override
  String get rewardTaxTitle => 'Tax rate:';

  @override
  String get rewardTaxPrincipal => 'Principal (G)';

  @override
  String get rewardTaxAmount => 'Tax (G)';

  @override
  String get rewardAmountHint => 'Amount';

  @override
  String get rewardFailed => 'Reward failed, check your login or network';

  @override
  String get authExpiredTitle => 'Session expired';

  @override
  String get authExpiredHint =>
      'Your sign-in has expired. Please sign in again to continue.';

  @override
  String get authExpiredRelogin => 'Sign in';

  @override
  String get cacheClean => 'Clear cache';

  @override
  String get cacheCleared => 'Cache cleared';

  @override
  String get clear => 'Clear';

  @override
  String get readerPageTurn => 'Page turn animation';

  @override
  String get readerPageTurnNone => 'Default';

  @override
  String get readerPageTurnCover => 'Cover';

  @override
  String get readerPageTurnCurl => 'Depth';

  @override
  String get readerPageTurnPeel => 'Page curl';

  @override
  String get readerPageTurnTranslate => 'Slide';

  @override
  String get readerPageTurnCoverFade => 'Cover (transparent)';

  @override
  String get webDavSyncTitle => 'WebDAV sync';

  @override
  String get webDavSyncSubtitle =>
      'Sync settings, reading progress and account data over WebDAV';

  @override
  String get webDavConfigTitle => 'WebDAV configuration';

  @override
  String get webDavAddress => 'WebDAV address';

  @override
  String get webDavAddressHint => 'https://example.com/dav/';

  @override
  String get webDavUsername => 'Username';

  @override
  String get webDavUsernameHint => 'WebDAV username';

  @override
  String get webDavPassword => 'Password';

  @override
  String get webDavPasswordHint => 'WebDAV password';

  @override
  String get webDavSyncPassword => 'Sync password';

  @override
  String get webDavSyncPasswordHint =>
      'Set once; used to encrypt cloud snapshots';

  @override
  String get webDavSyncPasswordWarning =>
      'The sync password is never uploaded; changing it makes old snapshots unreadable.';

  @override
  String get webDavTestConnection => 'Test connection';

  @override
  String get webDavTestSuccess => 'Connection succeeded';

  @override
  String get webDavTestFailed => 'Connection failed';

  @override
  String get webDavSave => 'Save';

  @override
  String get webDavMoreSettings => 'More sync settings';

  @override
  String get webDavConfigSaved => 'WebDAV configuration saved';

  @override
  String get webDavInvalidConfig =>
      'Enter the WebDAV address and sync password';

  @override
  String get webDavConnection => 'Connection';

  @override
  String get webDavMode => 'Sync mode';

  @override
  String get webDavModeRealtime => 'Real-time';

  @override
  String get webDavModeDataSaver => 'Data saver';

  @override
  String get webDavModeManual => 'Manual only';

  @override
  String get webDavModeRealtimeHint =>
      'Upload about 15 seconds after a change, with a 30-second cap';

  @override
  String get webDavModeDataSaverHint =>
      'Batch changes and upload at most every 30 minutes';

  @override
  String get webDavModeManualHint => 'Only runs after you tap sync';

  @override
  String get webDavRetention => 'Backup retention';

  @override
  String get webDavRetentionAll => 'All platforms';

  @override
  String get webDavRetentionPerPlatform => 'Per platform';

  @override
  String get webDavRetentionHint =>
      'Number of snapshots kept for each platform';

  @override
  String get webDavScope => 'Sync scope';

  @override
  String get webDavScopeHint =>
      'Unchecked data is neither uploaded nor overwritten by the cloud';

  @override
  String get webDavScopeAppSettings => 'App settings';

  @override
  String get webDavScopeReaderSettings => 'Reader settings';

  @override
  String get webDavScopeProgress => 'Reading progress';

  @override
  String get webDavScopeReadingHistory => 'Reading history';

  @override
  String get webDavScopeSearchHistory => 'Search history';

  @override
  String get webDavScopeAccounts => 'Accounts & cookies';

  @override
  String get webDavScopeFonts => 'Custom fonts';

  @override
  String get webDavScopePaper => 'Custom background images';

  @override
  String get webDavLogs => 'Sync logs';

  @override
  String get webDavTasks => 'Sync tasks';

  @override
  String get webDavForceUpload => 'Force upload this device';

  @override
  String get webDavForceUploadTitle => 'Force upload this device?';

  @override
  String get webDavForceUploadConfirm =>
      'The local data will be uploaded as the newest backup and replace a newer cloud copy.';

  @override
  String get webDavRestore => 'Restore from cloud';

  @override
  String get webDavRestoreTitle => 'Choose a cloud backup';

  @override
  String get webDavRestoreConfirmTitle => 'Restore cloud backup?';

  @override
  String webDavRestoreConfirm(Object platform, Object version) {
    return 'Local data will be replaced by the $platform snapshot at version $version.';
  }

  @override
  String get webDavRestoreEmpty => 'No cloud backups found';

  @override
  String get webDavSyncNow => 'Sync now';

  @override
  String get webDavPending => 'Pending sync';

  @override
  String get webDavSynced => 'Synced';

  @override
  String get webDavSyncing => 'Syncing';

  @override
  String get webDavSyncFailedShort => 'Sync failed';

  @override
  String get webDavNotConfigured => 'Not configured';

  @override
  String get webDavSyncErrorTitle => 'WebDAV sync failed';

  @override
  String get webDavRetry => 'Retry';

  @override
  String get webDavViewTasks => 'View tasks';

  @override
  String get webDavLastSync => 'Last sync';

  @override
  String get webDavNeverSynced => 'Never synced';

  @override
  String get webDavAdvancedSection => 'Sync settings';

  @override
  String get syncTaskTitle => 'Sync tasks';

  @override
  String get syncTaskCurrent => 'Current task';

  @override
  String get syncTaskHistory => 'Recent tasks';

  @override
  String get syncTaskEmpty => 'No sync tasks';

  @override
  String get syncLogTitle => 'Sync logs';

  @override
  String get syncLogEmpty => 'No sync logs';

  @override
  String get syncLogClear => 'Clear logs';

  @override
  String get syncLogClearConfirmTitle => 'Clear sync logs?';

  @override
  String get syncLogClearConfirm =>
      'All sync logs saved on this device will be removed.';

  @override
  String get syncLogSuccess => 'Succeeded';

  @override
  String get syncLogFailed => 'Failed';

  @override
  String get syncLogFile => 'File';

  @override
  String get syncLogVersion => 'Version';

  @override
  String get syncLogPlatform => 'Platform';

  @override
  String get syncLogDuration => 'Duration';

  @override
  String get syncLogError => 'Error';

  @override
  String get syncTaskStatusRunning => 'Running';

  @override
  String get syncTaskStatusCompleted => 'Completed';

  @override
  String get syncTaskStatusFailed => 'Failed';

  @override
  String get syncTaskStatusCanceled => 'Canceled';

  @override
  String get syncTaskActionSync => 'Sync';

  @override
  String get syncTaskActionUpload => 'Upload';

  @override
  String get syncTaskActionDownload => 'Download';

  @override
  String get syncTaskActionForceUpload => 'Force upload';

  @override
  String get syncTaskActionRestore => 'Restore backup';

  @override
  String get syncTaskTriggerManual => 'Manual';

  @override
  String get syncTaskTriggerStartup => 'Startup';

  @override
  String get syncTaskTriggerResume => 'Resumed';

  @override
  String get syncTaskTriggerPause => 'Background';

  @override
  String get syncTaskTriggerChange => 'Data changed';

  @override
  String get syncTaskTriggerImport => 'Backup imported';

  @override
  String get syncTaskTriggerForce => 'Force upload';

  @override
  String get syncTaskTriggerRestore => 'Restore';

  @override
  String get syncTaskTriggerRecovery => 'Recover upload';

  @override
  String get syncLogDirectionUpload => 'Upload';

  @override
  String get syncLogDirectionDownload => 'Download';

  @override
  String get syncLogDirectionCheck => 'Check';

  @override
  String get syncLogDirectionDelete => 'Cleanup';

  @override
  String get syncPlatformUnknown => 'Unknown platform';

  @override
  String get syncErrorNotConfigured => 'WebDAV is not fully configured';

  @override
  String get syncErrorAuth =>
      'Authentication failed; check the WebDAV credentials';

  @override
  String get syncErrorForbidden => 'The WebDAV server denied access';

  @override
  String get syncErrorNotFound => 'WebDAV address or directory not found';

  @override
  String get syncErrorConflict => 'Remote file conflict';

  @override
  String get syncErrorMethodNotAllowed =>
      'This WebDAV service does not support a required method';

  @override
  String get syncErrorInsufficientStorage => 'WebDAV storage is full';

  @override
  String get syncErrorTimeout => 'Connection timed out; try again later';

  @override
  String get syncErrorNetwork => 'Network connection failed';

  @override
  String get syncErrorProtocol => 'WebDAV returned an unrecognized response';

  @override
  String get syncErrorServer => 'WebDAV server error';

  @override
  String get syncErrorPassword =>
      'Wrong sync password or unreadable cloud snapshot';

  @override
  String get syncErrorFormat => 'Unsupported or damaged cloud snapshot';

  @override
  String get syncErrorUnknown => 'Unknown error';

  @override
  String get syncLogActionPrune => 'Prune old backups';

  @override
  String get syncPhasePreparing => 'Preparing';

  @override
  String get syncPhaseChecking => 'Checking remote';

  @override
  String get syncPhaseBuilding => 'Building snapshot';

  @override
  String get syncPhaseUploading => 'Uploading snapshot';

  @override
  String get syncPhasePruning => 'Pruning old backups';

  @override
  String get syncPhaseCompleted => 'Completed';

  @override
  String get syncPhaseUpToDate => 'Up to date';

  @override
  String get syncPhaseDownloading => 'Downloading snapshot';

  @override
  String get syncPhaseApplying => 'Applying snapshot';

  @override
  String get syncPhaseFailed => 'Failed';

  @override
  String get syncLogPrivacyNote =>
      'Logs do not store the WebDAV URL, username, password, sync password, cookies, or account list. Failures record only an error category.';

  @override
  String get syncLogActionConfig => 'Connection settings';

  @override
  String get syncTaskTriggerConfig => 'Config';

  @override
  String syncLogRemoteCount(Object count) {
    return '$count remote snapshots';
  }

  @override
  String syncLogCount(Object count) {
    return 'Count: $count';
  }

  @override
  String syncLogVersionPair(Object local, Object remote) {
    return 'Local v$local · Remote v$remote';
  }

  @override
  String get syncLogBytes => 'Size (bytes)';

  @override
  String get syncLogStateStarted => 'Sync started';

  @override
  String get syncLogStateScheduled => 'Auto sync scheduled';

  @override
  String get syncLogStateRecovered => 'Previous upload confirmed';

  @override
  String get syncLogStateRemoteListed => 'Remote snapshots loaded';

  @override
  String get syncLogStateRemoteEmpty => 'No cloud snapshots';

  @override
  String get syncLogStateDownloaded => 'Snapshot downloaded';

  @override
  String get syncLogStateApplied => 'Snapshot applied';

  @override
  String get syncLogStateSnapshotBuilt => 'Snapshot generated';

  @override
  String get syncLogStateUploaded => 'Snapshot uploaded';

  @override
  String get syncLogStateLatestUploading => 'Updating latest';

  @override
  String get syncLogStateLatestUploaded => 'latest updated';

  @override
  String get syncLogStateLatestUploadFailed => 'latest update failed';

  @override
  String get syncLogStatePruned => 'Old backups cleaned';

  @override
  String get syncLogStatePruneFailed => 'Old backup cleanup failed';

  @override
  String get syncLogStateTested => 'Connection test';

  @override
  String get syncLogStateResult => 'Sync record';

  @override
  String get historyOpenRecords => 'Opened';

  @override
  String get historyReadingRecords => 'Reading';

  @override
  String get historyKindNovel => 'Novel';

  @override
  String get historyKindPost => 'Post';

  @override
  String get historyKindWeb => 'Web page';

  @override
  String get historyNoOpenRecords => 'No opened records yet';

  @override
  String get historyNoReadingRecords => 'No reading records yet';

  @override
  String historyPageOf(Object page, Object total) {
    return 'Page $page/$total';
  }

  @override
  String historyScrollProgress(Object percent) {
    return 'Scrolled $percent%';
  }

  @override
  String historyUntitledNovel(Object id) {
    return 'Novel $id';
  }

  @override
  String get noticePushSettings => 'Message notifications';

  @override
  String get noticePushEnable => 'Enable message notifications';

  @override
  String get noticePushEnableHint =>
      'Check novel updates, system messages and replies in the background';

  @override
  String get noticePushAllAccounts => 'Push for all accounts';

  @override
  String get noticePushAllAccountsHint =>
      'Check each account separately; the notification title shows the account name';

  @override
  String get noticePushTypes => 'Notification types';

  @override
  String get noticePushNovelUpdate => 'Novel updates';

  @override
  String get noticePushSystem => 'System messages';

  @override
  String get noticePushReply => 'Replies';

  @override
  String get noticePushInterval => 'Check interval';

  @override
  String get noticePushHideContent => 'Hide notification content';

  @override
  String get noticePushHideContentHint =>
      'Show only the message type and count';

  @override
  String get noticePushBackground => 'Background keepalive';

  @override
  String get noticePushBackgroundHint =>
      'Keep checking in the background; whether it resumes after reboot depends on the system.';

  @override
  String get noticePushBackgroundUnsupported =>
      'Background keepalive is not supported on this platform';

  @override
  String get noticePushBatteryOptimization => 'Ignore battery optimization';

  @override
  String get noticePushBatteryOptimizationOn => 'Background activity allowed';

  @override
  String get noticePushBatteryOptimizationOff =>
      'Not allowed; switching apps may pause checks';

  @override
  String get noticePushAllow => 'Allow';

  @override
  String get noticePushNotificationPermission => 'Notification permission';

  @override
  String get noticePushNotificationPermissionOn => 'Granted';

  @override
  String get noticePushNotificationPermissionOff => 'Not granted';

  @override
  String get noticePushNotificationGrant => 'Grant';

  @override
  String get noticePushBackgroundTitle => 'Masiro messages';

  @override
  String get noticePushBackgroundText =>
      'Checking novel updates, system messages and replies';

  @override
  String get noticePushChannelNovel => 'Novel updates';

  @override
  String get noticePushChannelSystem => 'System messages';

  @override
  String get noticePushChannelReply => 'Replies';

  @override
  String get noticePushChannelDesc => 'Message notifications';

  @override
  String get noticePushChannelBackground => 'Message push background service';

  @override
  String get noticePushChannelBackgroundDesc => 'Keeps checking for messages';

  @override
  String noticePushNewMessages(Object count) {
    return '$count new messages';
  }

  @override
  String noticePushBatchTitle(Object count, Object type) {
    return '$type ($count)';
  }

  @override
  String noticePushReplyBody(Object content, Object name) {
    return '$name replied to you: $content';
  }

  @override
  String get noticePushOpenNotificationSettings =>
      'Open system notification settings';

  @override
  String get noticePushTest => 'Send test notification';

  @override
  String get noticePushTestTitle => 'Test notification';

  @override
  String get noticePushTestBody => 'Message notifications are enabled';

  @override
  String get noticePushTestSent => 'Test notification sent';

  @override
  String get noticePushNoAccount => 'No account is signed in';

  @override
  String get noticePushPermissionDenied =>
      'Notification permission not granted; allow it in system settings';

  @override
  String get noticePushBackgroundRunning => 'Background keepalive is running';

  @override
  String get homeWidgetRecentReading => 'Recent reading';

  @override
  String get homeWidgetEmptyFavorites => 'No favorites yet';

  @override
  String get homeWidgetEmptyUpdates => 'No recent updates';

  @override
  String get homeWidgetEmptyReading => 'No reading history yet';

  @override
  String get homeWidgetOpen => 'Open Masiro to view';

  @override
  String get webDavRestoreLoginCookies => 'Restore login cookies';

  @override
  String get webDavRestoreLoginCookiesHint =>
      'Backups always include login cookies. On restore, only accounts without a usable local login use backup cookies; existing logins are kept. Turn off to leave all local login cookies untouched.';

  @override
  String get webDavRestoreLoginProtected =>
      'Accounts with a usable local login are kept and will not be overwritten by cookies in the snapshot.';

  @override
  String get webDavRestoreLoginDisabled =>
      'This restore will not restore login cookies.';

  @override
  String get readerPaperFixedTurnBackground =>
      'Fixed background pattern when turning pages';

  @override
  String get readerPaperFixedTurnBackgroundHint =>
      'Applies to Cover, Depth and Slide. Off: the pattern on the next page moves in and covers the old one. On: the pattern stays fixed across page turns (original style).';

  @override
  String get syncErrorCanceled => 'Sync canceled';

  @override
  String get syncLogStateCanceled => 'Canceled';

  @override
  String get ohosBackgroundProtection =>
      'Background protection (HarmonyOS experimental)';

  @override
  String get ohosBackgroundHint =>
      'Long-running tasks and PiP increase battery use; a persistent notification does not guarantee the process stays alive. Download and location are mutually exclusive; other modes can be combined.';

  @override
  String get ohosBackgroundDownload => 'Simulated download';

  @override
  String get ohosBackgroundDownloadHint =>
      'Reuses the system data-transfer continuous task and shares it with real downloads/sync; shows a background card.';

  @override
  String get ohosBackgroundLocation => 'Simulated location';

  @override
  String get ohosBackgroundLocationHint =>
      'Requires location permission; location is never collected or uploaded; used only for system keep-alive.';

  @override
  String get ohosBackgroundPip => 'Simulated picture-in-picture';

  @override
  String get ohosBackgroundPipHint =>
      'Shows a small PiP window in the background when supported, to keep the process alive.';

  @override
  String get ohosBackgroundNotification => 'Persistent notification';

  @override
  String get ohosBackgroundNotificationHint =>
      'Shows a persistent notification only; it is not a continuous task and the system may still reclaim the process.';

  @override
  String get ohosBackgroundLocationDenied =>
      'Location permission denied; simulated location was not enabled';

  @override
  String get syncLogStateCanceling => 'Canceling';

  @override
  String get announcementEmpty => 'No announcements yet';

  @override
  String get announcementContentEmpty => 'This announcement has no content.';

  @override
  String get retry => 'Retry';

  @override
  String get historyKindAnnouncement => 'Announcement';

  @override
  String get forum => 'Forum';

  @override
  String get forumSearchHint => 'Search forums';

  @override
  String get forumPostSearchHint => 'Search post titles';

  @override
  String get forumPinned => 'Pinned';

  @override
  String get forumFollow => 'Follow';

  @override
  String get forumFollowed => 'Following';

  @override
  String get forumOnlyAuthor => 'Only the author';

  @override
  String get forumPost => 'Post';

  @override
  String get forumSortReplies => 'By replies';

  @override
  String get forumSortPublished => 'By publish time';

  @override
  String get forumNoForums => 'No forums yet';

  @override
  String get forumNoPosts => 'No posts yet';

  @override
  String get forumNoComments => 'No comments yet';

  @override
  String get forumTypeChat => 'Chat';

  @override
  String get forumTypeWater => 'Water';

  @override
  String get forumTypeTranslation => 'Translation';

  @override
  String get forumTypeCoin => 'Giveaway';

  @override
  String get forumRefinement => 'Featured';

  @override
  String get loadMore => 'Load more';

  @override
  String get historyKindForum => 'Forum';

  @override
  String get forumStatFollow => 'followers';

  @override
  String get forumStatPosts => 'posts';

  @override
  String get forumStatViews => 'views';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get like => 'Like';

  @override
  String get unlike => 'Unlike';

  @override
  String get rating => 'Rate';

  @override
  String get collect => 'Collect';

  @override
  String get uncollect => 'Remove from collection';

  @override
  String get share => 'Share';

  @override
  String get rewardSuccess => 'Reward sent';

  @override
  String get ratingHint => 'Rate post #1; this consumes your own points';

  @override
  String get ratingScore => 'Coin rating';

  @override
  String get ratingRange => 'Rating range 10–30';

  @override
  String get ratingReason => 'Reason';

  @override
  String get ratingReasonHint => 'Rating reason';

  @override
  String get ratingSendNotice => 'Send rating notification';

  @override
  String get ratingSuccess => 'Rating submitted';

  @override
  String get ratingFailed => 'Rating failed';

  @override
  String get ratingReasonEmpty => 'Please enter a rating reason';

  @override
  String get novelFavorites => 'Novel favorites';

  @override
  String get forumFavorites => 'Forum favorites';

  @override
  String get uncollectConfirm => 'Remove this item from your collection?';

  @override
  String get syncPhasePublishing => 'Publishing latest backup';

  @override
  String get syncCancelUnavailable =>
      'Cancellation is not available at this stage';

  @override
  String get paywallTitle => 'Paid chapter';

  @override
  String get paywallBookLabel => 'Book:';

  @override
  String get paywallChapterLabel => 'Chapter:';

  @override
  String get payNow => 'Pay now';

  @override
  String get payConfirmTitle => 'Coin payment';

  @override
  String payConfirmMessage(Object cost) {
    return 'Pay $cost coins?';
  }

  @override
  String readerLevelRequired(int level) {
    return 'Your account level is too low. Level $level or higher is required to read this chapter.';
  }

  @override
  String get readerLevelRequiredUnknown =>
      'Your account level is too low to read this chapter.';

  @override
  String get forumNewPost => 'New post';

  @override
  String get forumPostSettings => 'Post settings';

  @override
  String get forumPostEdit => 'Edit post';

  @override
  String get forumPostTitleHint => 'Enter a title';

  @override
  String get forumPostBodyHint => 'Enter post content';

  @override
  String get forumPostType => 'Category';

  @override
  String get forumPostTypeChat => 'Chat';

  @override
  String get forumPostTypeWater => 'Off-topic';

  @override
  String get forumPostTypeTranslation => 'Translation';

  @override
  String get forumPostTypeGiveaway => 'Giveaway';

  @override
  String get forumPostHb => 'Total coins';

  @override
  String get forumPostSplit => 'Recipients';

  @override
  String get forumPostRate => 'Rate';

  @override
  String get forumPostCost => 'Ticket cost';

  @override
  String get forumPostPublish => 'Publish';

  @override
  String get forumPostSave => 'Save';

  @override
  String get forumPostPublished => 'Post published';

  @override
  String get forumPostTitleEmpty => 'Title cannot be empty';

  @override
  String get forumPostBodyEmpty => 'Content cannot be empty';

  @override
  String get forumPostCloseNotice => 'Disable notifications';

  @override
  String get forumPostOpenNotice => 'Enable notifications';

  @override
  String get forumPostSetLevel => 'Set level limit';

  @override
  String get forumPostEditLevel => 'Change level limit';

  @override
  String get forumPostUnlimitLevel => 'Remove level limit';

  @override
  String get forumPostSetCost => 'Set paid limit';

  @override
  String get forumPostEditCost => 'Change paid limit';

  @override
  String get forumPostUnlimitCost => 'Remove paid limit';

  @override
  String get forumPostDelete => 'Delete post';

  @override
  String get forumPostDeleteConfirm => 'Delete this post?';

  @override
  String get forumPostDeleteSuccess => 'Post deleted';

  @override
  String get forumPostLevelPrompt => 'Level limit (1–9)';

  @override
  String get forumPostCostPrompt => 'Paid amount';

  @override
  String get draftRestore => 'Recover draft';

  @override
  String get draftRestoreConfirm =>
      'Overwrite current content with the saved draft?';

  @override
  String get draftNoCache => 'No saved draft';

  @override
  String get readerSettingsLocal => 'Local settings';

  @override
  String get readerSettingsOnline => 'Online settings';

  @override
  String get readerSettingsOnlineHint =>
      'Online settings are saved to the site account; they do not change local reading settings.';

  @override
  String get save => 'Save';

  @override
  String get submit => 'Submit';

  @override
  String get siteFormNoOptions => 'No options available';

  @override
  String get siteFormRequired => 'Required';

  @override
  String get add => 'Add';

  @override
  String get search => 'Search';

  @override
  String get myItems => 'My items';

  @override
  String get myItemsSort => 'Sort';

  @override
  String get myItemsQuantity => 'Quantity';

  @override
  String get useAll => 'Use all';

  @override
  String get noItems => 'No items';

  @override
  String get myStyles => 'My styles';

  @override
  String get noStyles => 'No styles';

  @override
  String get noRecords => 'No records';

  @override
  String get editPrice => 'Change price';

  @override
  String get price => 'Price';

  @override
  String get itemAuction => 'Item auction';

  @override
  String get styleAuction => 'Style auction';

  @override
  String get authApply => 'Permission request';

  @override
  String get novelApply => 'Novel request';

  @override
  String get forumApply => 'Forum request';

  @override
  String get unsealApply => 'Unban request';

  @override
  String get myReports => 'My reports';

  @override
  String get myApplications => 'My applications';

  @override
  String get forumPaywallTitle => 'Paid post';

  @override
  String get forumPaywallPostLabel => 'Post:';

  @override
  String get forumPaywallCostPrefix => 'Buying this post costs';

  @override
  String get autoCleanImage => 'Auto-clean images';

  @override
  String get autoCleanImageHint =>
      'Images not viewed within the interval are removed';

  @override
  String get autoCleanImageInterval => 'Auto-clean interval';

  @override
  String get sixHours => '6 hours';

  @override
  String get twelveHours => '12 hours';

  @override
  String get oneDay => '1 day';

  @override
  String get threeDays => '3 days';

  @override
  String get sevenDays => '7 days';

  @override
  String get fifteenDays => '15 days';

  @override
  String get thirtyDays => '30 days';

  @override
  String get webDavQrImport => 'Scan to import';

  @override
  String get webDavQrExport => 'Export QR code';

  @override
  String get webDavQrTitle => 'WebDAV config QR';

  @override
  String get webDavQrPin => 'PIN';

  @override
  String get webDavQrWarning =>
      'Contains your WebDAV address, username, password and sync password. Do not screenshot or share it; the other device needs the PIN above.';

  @override
  String get webDavQrScanTitle => 'Scan WebDAV QR';

  @override
  String get webDavQrScanHint =>
      'Point the camera at the WebDAV config QR on the other device';

  @override
  String get webDavQrPinPrompt => 'Enter the 6-digit PIN';

  @override
  String get webDavQrPinHint => 'Enter the PIN shown on the other device';

  @override
  String get webDavQrInvalid => 'Not a valid WebDAV config QR';

  @override
  String get webDavQrWrongPin => 'Wrong PIN, or the QR code was altered';

  @override
  String get webDavQrUnsupported => 'This QR code needs a newer app version';

  @override
  String get webDavQrMalformed => 'The QR code is damaged or invalid';

  @override
  String get webDavQrCameraUnavailable => 'Camera unavailable';

  @override
  String get webDavQrImportConfirm => 'Import WebDAV config?';

  @override
  String get webDavQrImportConfirmHint =>
      'This will use the address, username, password and sync password from the QR; other sync settings stay unchanged.';

  @override
  String get webDavQrImported => 'WebDAV config imported';

  @override
  String get webDavQrCopyPin => 'Copy PIN';

  @override
  String get webDavQrCopied => 'PIN copied';

  @override
  String get importAction => 'Import';

  @override
  String get pinShortcutAction => 'Add to home screen';

  @override
  String get pinShortcutSent => 'Shortcut request sent';

  @override
  String get pinShortcutFailed => 'Unable to add home screen shortcut';

  @override
  String get homeWidgetForumFavorites => 'Forum favorites · Forums';

  @override
  String get homeWidgetPostFavorites => 'Forum favorites · Posts';

  @override
  String get homeWidgetEmptyForumFavorites => 'No forum favorites yet';

  @override
  String get homeWidgetEmptyPostFavorites => 'No post favorites yet';

  @override
  String get readerSpacing => 'Spacing';

  @override
  String get readerPageTurnReduceMotionOpen => 'Open Reduce motion setting';

  @override
  String get readerPageTurnReduceMotionHint =>
      'Reduce motion is on. Turn it off in More → Settings → Reduce motion';

  @override
  String get readerLineHeight => 'Line height';

  @override
  String get readerFont => 'Font';

  @override
  String get readerFontSystem => 'System default';

  @override
  String get readerFontCustom => 'Imported font';

  @override
  String get readerFontImport => 'Import font file (.ttf / .otf)';

  @override
  String get readerFontRemove => 'Delete imported font';

  @override
  String get readerAutoDownload => 'Auto-download read chapters';

  @override
  String get readerAutoDownloadHint =>
      'Save chapters to Downloads when opened, so they can be reread offline';

  @override
  String get appLinks => 'Open Masiro links in this app';

  @override
  String get appLinksEnabledHint =>
      'On: masiro.me and masi.ro links in other apps open here';

  @override
  String get appLinksDisabledHint =>
      'Off: tap to open system settings, turn on \"Open supported links\", then select every address under \"Add link\"';

  @override
  String get appLinksUnknownHint =>
      'You can choose this app when tapping masiro.me or masi.ro links; tap to open system settings';

  @override
  String get appLinksOpenFailed => 'Could not open system settings';

  @override
  String get settingsGroupAppearance => 'Appearance & language';

  @override
  String get settingsGroupReading => 'Reading';

  @override
  String get settingsGroupNavigation => 'Home & navigation';

  @override
  String get settingsGroupLinks => 'Links';

  @override
  String get settingsGroupAccount => 'Account & notifications';

  @override
  String get settingsGroupData => 'Data & maintenance';

  @override
  String get readerOther => 'Other';

  @override
  String get readerPageTurnInstant => 'No animation';

  @override
  String get readerPageTurnInstantHint =>
      'Taps and swipes switch pages instantly. To turn off all animations, go to More → Settings → Reduce motion';

  @override
  String get favoritesSortRecentRead => 'Recently read';

  @override
  String get favoritesSortUpdated => 'Recently updated';

  @override
  String get favoritesSortTitle => 'Title';

  @override
  String get favoritesSortSite => 'Site order';

  @override
  String get favoritesFilterAll => 'All';

  @override
  String get favoritesFilterRead => 'Read';

  @override
  String get favoritesFilterUnread => 'Unread';

  @override
  String favoritesCount(int count) {
    return '$count total';
  }

  @override
  String get settingsNovelDetailBackground => 'Novel detail cover background';

  @override
  String get settingsNovelDetailBackgroundHint =>
      'Show the cover background at the top of novel details. Turn off to restore the plain page.';

  @override
  String get settingsNovelDetailBackgroundTop =>
      'Extend detail background to top bar';

  @override
  String get settingsNovelDetailBackgroundTopHint =>
      'Show the cover behind the status bar and top bar; make the top bar and status icons white.';

  @override
  String get settingsEinkPageFlash => 'E-ink page flash';

  @override
  String get settingsEinkPageFlashHint =>
      'Flash the whole screen once after each page turn. Best for e-ink screens.';

  @override
  String get chapterExpandAll => 'Expand all';

  @override
  String get chapterCollapseAll => 'Collapse all';

  @override
  String get chapterReverseOrder => 'Reverse order';

  @override
  String get chapterRestoreOrder => 'Restore order';

  @override
  String get backToTop => 'Back to top';

  @override
  String get updatePopupTitle => 'What\'s new';

  @override
  String get updatePopupDontRemind => 'Don\'t remind me again';

  @override
  String get settingsUpdatePopupTitle => 'Update popup';

  @override
  String get settingsUpdatePopupStatusOn =>
      'Current: show on first launch of a new version';

  @override
  String get settingsUpdatePopupStatusOff => 'Current: reminders disabled';

  @override
  String get settingsUpdatePopupResetAction => 'Reset';

  @override
  String get settingsUpdatePopupResetConfirmTitle => 'Reset update reminder';

  @override
  String get settingsUpdatePopupResetConfirmMessage =>
      'After resetting, this version will not show again. The next new version will show the update notes once.';

  @override
  String get settingsUpdatePopupResetDone => 'Update reminder reset';

  @override
  String get updateGithubDownload => 'GitHub download';

  @override
  String get updateInAppDownload => 'Download in app';

  @override
  String get updateNoMatchingAsset =>
      'No matching package found for this platform. Use GitHub download.';

  @override
  String get updateDownloading => 'Downloading update';

  @override
  String get updateVerifying => 'Verifying package';

  @override
  String get updateDownloadComplete => 'Download complete, opening installer';

  @override
  String get updateVerifyFailed =>
      'Package verification failed. Please download again.';

  @override
  String get updateOpenFailed =>
      'Unable to open the downloaded file. Choose an app manually.';

  @override
  String get copyText => 'Copy';

  @override
  String get selectAll => 'Select all';

  @override
  String get searchInChapter => 'Find in chapter';

  @override
  String get searchWeb => 'Web search';

  @override
  String get searchInChapterHint => 'Enter a keyword to search this chapter';

  @override
  String get searchInChapterEmpty => 'No matches found';

  @override
  String get boundaryNextChapter => 'next chapter';

  @override
  String get boundaryPreviousChapter => 'previous chapter';

  @override
  String get boundaryEnter => 'Go to';

  @override
  String get boundaryReleaseEnter => 'Release for';

  @override
  String get boundaryPullLeftEnter => 'Pull left for';

  @override
  String get boundaryPullRightEnter => 'Pull right for';

  @override
  String get boundaryPullUpEnter => 'Pull up for';

  @override
  String get boundaryPullDownEnter => 'Pull down for';

  @override
  String get boundaryPullLeftStay => 'Pull left to stay';

  @override
  String get boundaryPullRightStay => 'Pull right to stay';

  @override
  String get boundaryPullUpStay => 'Pull up to stay';

  @override
  String get boundaryPullDownStay => 'Pull down to stay';

  @override
  String get boundaryInThisChapter => 'in this chapter';

  @override
  String get boundaryAboutToSwitch => 'Switching soon';

  @override
  String get boundarySwitching => 'Switching';

  @override
  String get favoritesView => 'View';

  @override
  String get favoritesViewCard => 'Cards';

  @override
  String get favoritesViewList => 'List';

  @override
  String get favoritesViewGrid => 'Cover grid';

  @override
  String selectionCount(String count) {
    return '$count selected';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String uncollectSelectedConfirm(String count) {
    return 'Remove $count items from favorites?';
  }

  @override
  String uncollectSelectedPartial(String failed) {
    return '$failed could not be removed and are still selected';
  }

  @override
  String get novelTypeOriginal => 'Original';

  @override
  String get novelTypeTranslated => 'Translation';

  @override
  String get novelUpdated => 'Updated';

  @override
  String get novelStatComments => 'Comments';

  @override
  String get novelStatLikes => 'Likes';

  @override
  String get novelStatCollections => 'Favorites';

  @override
  String get novelStatViews => 'Views';

  @override
  String get novelSource => 'Source';

  @override
  String get novelStatusOngoing => 'Ongoing';

  @override
  String get novelStatusCompleted => 'Completed';

  @override
  String get novelOrderCollections => 'Most collected';

  @override
  String get novelOrderWords => 'Longest';

  @override
  String get novelLength => 'Length';

  @override
  String novelLengthValue(String words, String chapters) {
    return '$words characters · $chapters chapters';
  }

  @override
  String get readerWritingMode => 'Text direction';

  @override
  String get readerWritingModeHorizontal => 'Horizontal';

  @override
  String get readerWritingModeVertical => 'Vertical';

  @override
  String get readerDirectionVerticalWritingHint =>
      'Vertical text only works with horizontal page turns; columns follow the same direction';

  @override
  String get systemLibraryMissingTitle => 'System components missing';

  @override
  String get systemLibraryMpv =>
      '• libmpv: read-aloud (TTS) can\'t play sound.';

  @override
  String get systemLibraryEspeak =>
      '• espeak-ng: the system voice for read-aloud is unavailable. Online voices still work.';

  @override
  String get systemLibraryXdgOpen =>
      '• xdg-open: downloaded update files can\'t be opened automatically.';

  @override
  String get systemLibraryOthersFine => 'Everything else works normally.';

  @override
  String get systemLibraryInstallHint =>
      'Run this command in a terminal, then restart the app:';

  @override
  String get systemLibraryInstallGeneric =>
      'Install these with your system\'s package manager, then restart the app.';

  @override
  String get systemLibraryShowInstall => 'Show how to install';

  @override
  String novelDetailCachedAt(String time) {
    return 'Showing the copy saved $time';
  }

  @override
  String get readerExitTitle => 'Leave reader';

  @override
  String get readerExitMessage =>
      'Leave reading mode? Your progress is saved automatically.';

  @override
  String get readerOpenNovelDetail => 'Novel details';

  @override
  String get readerLiked => 'Liked';

  @override
  String get readerUnliked => 'Like removed';

  @override
  String get readerReward => 'Reward';

  @override
  String get siteRanking => 'Rankings';

  @override
  String get siteGacha => 'Gacha';

  @override
  String get giveawayTotal => 'Total';

  @override
  String get giveawayCount => 'Shares';

  @override
  String get giveawayEach => 'Per share';

  @override
  String get giveawayRate => 'Win rate';

  @override
  String get giveawayRemaining => 'Left';

  @override
  String giveawayWon(String amount) {
    return 'You got $amount';
  }

  @override
  String get readerMoreComments => 'Load more comments';

  @override
  String get readerShowEndComments => 'Comments after each chapter';

  @override
  String get readerShowEndCommentsHint =>
      'Show the comments at the end of every chapter';

  @override
  String get readerEndCommentsClosed =>
      'Closed. You can turn it back on in reader settings';

  @override
  String get desktopAutostart => 'Launch at startup';

  @override
  String get desktopAutostartHint =>
      'Open Masiro automatically when you sign in.';

  @override
  String userPageNotFound(String name) {
    return 'No user page found for “$name”';
  }

  @override
  String get novelReadCache => 'Chapters saved while reading';

  @override
  String get downloadedNovels => 'Downloaded novels';

  @override
  String get downloadedNovelsHint =>
      'Your own downloads are not cache. Delete them in Downloads.';

  @override
  String get manage => 'Manage';

  @override
  String get trayStartTts => 'Start reading aloud';

  @override
  String get trayResumeTts => 'Resume reading aloud';

  @override
  String get trayPauseTts => 'Pause reading aloud';

  @override
  String get ttsNothingToResume => 'Nothing to resume';

  @override
  String get ttsTitle => 'Read aloud (TTS)';

  @override
  String get ttsCardSubtitle => 'Voice source, speed, voices and custom speech';

  @override
  String get ttsSource => 'Voice source';

  @override
  String get ttsSourceOnline => 'Online';

  @override
  String get ttsSourceSystem => 'System';

  @override
  String get ttsSourceCustom => 'Custom';

  @override
  String get ttsSourceOnlineHint =>
      'Natural online voices, no key needed; switches voice for Chinese, Japanese and Korean. The text is sent to the online speech service, and it fails without a network.';

  @override
  String get ttsSourceSystemHint =>
      'Uses the speech engine on this device. The text is not sent online; the matching voice data must be installed.';

  @override
  String get ttsSourceCustomHint =>
      'Uses the SSML speech service you enter. Its address, voice and key are included in WebDAV sync and full backups.';

  @override
  String get ttsKeepPlaying => 'Keep reading after leaving the reader';

  @override
  String get ttsKeepPlayingOn =>
      'Reading continues after you leave the reader. The floating bar is hidden; use the system media controls.';

  @override
  String get ttsKeepPlayingOff => 'Reading stops when you leave the reader.';

  @override
  String get ttsRate => 'Speed';

  @override
  String get ttsOnlineVoices => 'Online voices';

  @override
  String get ttsOnlineVoicesHint =>
      'One voice per text language, chosen automatically by default.';

  @override
  String get ttsEngine => 'Speech engine';

  @override
  String get ttsNoVoiceList =>
      'No system voices were found. The system default will be used.';

  @override
  String get ttsVoiceAuto => 'Automatic';

  @override
  String get ttsVoiceFemale => 'female';

  @override
  String get ttsVoiceMale => 'male';

  @override
  String get ttsLangChinese => 'Chinese';

  @override
  String get ttsLangJapanese => 'Japanese';

  @override
  String get ttsLangKorean => 'Korean';

  @override
  String get ttsLangOther => 'English / other';

  @override
  String get ttsCustomTitle => 'Custom SSML speech';

  @override
  String get ttsCustomHint =>
      'All fields below, including the address, key and voice, are saved on this device and included in WebDAV sync and full backups.';

  @override
  String get ttsCustomEndpoint => 'Service address (HTTPS)';

  @override
  String get ttsCustomVoiceId => 'Voice ID';

  @override
  String get ttsCustomLocale => 'Language / locale';

  @override
  String get ttsCustomName => 'Display name';

  @override
  String get ttsCustomAuth => 'Authentication';

  @override
  String get ttsCustomAuthNone => 'None';

  @override
  String get ttsCustomAuthAzure =>
      'Azure speech key (Ocp-Apim-Subscription-Key)';

  @override
  String get ttsCustomKey => 'Access key';

  @override
  String get ttsCustomFormat => 'Audio format';

  @override
  String get ttsCustomReady => 'Status: ready to read the current chapter';

  @override
  String get ttsCustomIncomplete => 'Status: setup incomplete';

  @override
  String get ttsLoadingVoice => 'Loading voice…';

  @override
  String get ttsOverlayTitle => 'System TTS overlay';

  @override
  String get ttsOverlayHint =>
      'Show TTS controls over the system desktop. Off by default; requires overlay permission.';

  @override
  String get ttsPlay => 'Play';

  @override
  String get ttsPause => 'Pause';

  @override
  String get ttsStop => 'Stop';

  @override
  String get ttsStart => 'Read aloud';

  @override
  String get ttsStopReading => 'Stop reading aloud';

  @override
  String get ttsLongPressHint => 'Long press for read-aloud settings';

  @override
  String get ttsSlower => 'Slower';

  @override
  String get ttsFaster => 'Faster';

  @override
  String get ttsPreviousSegment => 'Previous';

  @override
  String get ttsNextSegment => 'Next';

  @override
  String get ttsPlaying => 'Playing';

  @override
  String get ttsPaused => 'Paused';

  @override
  String get ttsDefaultTitle => 'Masiro read aloud';

  @override
  String get ttsChannelHint => 'Read-aloud playback controls';

  @override
  String get ttsChapterUnavailable => 'This chapter can\'t be read aloud yet';

  @override
  String get ttsNoText => 'This chapter has nothing to read aloud';

  @override
  String get ttsUnsupported =>
      'Reading aloud is not supported on this platform';

  @override
  String get ttsVoiceMissingTitle => 'Voice data missing';

  @override
  String ttsVoiceMissingBody(Object languages) {
    return 'The system has no voice data for $languages. Reading may be silent or wrong.';
  }

  @override
  String get ttsVoiceMissingHint =>
      'Install voice data in the system text-to-speech settings, or switch to online voices in the read-aloud settings.';

  @override
  String get ttsVoiceMissingContinue => 'Read anyway';

  @override
  String get ttsVoiceMissingOpenSystem => 'System speech settings';

  @override
  String get ttsVoiceMissingOpenApp => 'Read-aloud settings';

  @override
  String get ttsErrorNoText => 'This passage has no readable text';

  @override
  String get ttsErrorOnlineData => 'The online voice returned invalid data';

  @override
  String get ttsErrorOnlineLoad => 'Could not load the online voice';

  @override
  String get ttsErrorTooLong =>
      'The audio for this passage is too large to cache';

  @override
  String get ttsErrorOnlineCut =>
      'The online voice stopped early. Check your network and try again';

  @override
  String get ttsErrorOnlineConnect =>
      'Could not reach the online voice. Check your network and try again';

  @override
  String get ttsErrorSystemNoAudio => 'The system voice produced no audio';

  @override
  String ttsErrorSystem(Object detail) {
    return 'System voice failed: $detail';
  }

  @override
  String get ttsErrorNeedEspeak =>
      'The Linux system voice needs espeak-ng or espeak';

  @override
  String get ttsErrorCustomHttps => 'The custom TTS address must use HTTPS';

  @override
  String get ttsErrorCustomVoice => 'Custom TTS needs a voice and a language';

  @override
  String get ttsErrorCustomKey => 'Custom TTS needs an access key';

  @override
  String ttsErrorCustomHttp(Object code) {
    return 'The custom speech service returned HTTP $code';
  }

  @override
  String get ttsErrorCustomNoAudio =>
      'The custom speech service returned no audio';

  @override
  String get ttsErrorCustomTimeout => 'The custom speech service timed out';

  @override
  String ttsErrorCustomFailed(Object detail) {
    return 'The custom speech service failed: $detail';
  }

  @override
  String get ttsErrorCustomSetup =>
      'Set the custom TTS address, voice and language first';

  @override
  String get closeWindowTitle => 'Close Masiro';

  @override
  String get closeWindowMessage => 'Choose what closing the window does.';

  @override
  String get closeWindowRemember => 'Remember my choice';

  @override
  String get closeWindowMinimize => 'Minimize to tray';

  @override
  String get closeWindowExit => 'Quit';

  @override
  String get closeBehaviorTitle => 'When closing the window';

  @override
  String get closeBehaviorAsk => 'Ask every time';

  @override
  String get closeBehaviorMinimize => 'Remembered: minimize to tray';

  @override
  String get closeBehaviorExit => 'Remembered: quit';

  @override
  String get closeBehaviorResetDone => 'You will be asked every time again';

  @override
  String get desktopSyncTitle => 'WebDAV sync';

  @override
  String get desktopSyncing => 'WebDAV syncing';

  @override
  String get desktopSyncUploading => 'WebDAV syncing: uploading';

  @override
  String get desktopSyncDownloading => 'WebDAV syncing: downloading';

  @override
  String get desktopDownloadTitle => 'Offline download';

  @override
  String get undo => 'Undo';

  @override
  String get readerChapterList => 'Chapters';

  @override
  String get readerSearchInChapter => 'Search in chapter';

  @override
  String readerCreatedAt(Object time) {
    return 'Created $time';
  }

  @override
  String readerUpdatedAt(Object time) {
    return 'Updated $time';
  }

  @override
  String get readerLikeFailed => 'Could not like. Check your login or network';

  @override
  String readerLinkCopied(Object link) {
    return 'Link copied: $link';
  }

  @override
  String get rewardAmountInvalid => 'Enter a whole number above 0';

  @override
  String get usageGuide => 'User Guide';

  @override
  String get changelog => 'Changelog';

  @override
  String get downloadsActive => 'Downloading';

  @override
  String get downloadsNoActive => 'No novels are downloading';

  @override
  String get downloadsNoFinished => 'No downloaded novels yet';

  @override
  String get downloadStatusRunning => 'Downloading';

  @override
  String get downloadStatusFailed => 'Download failed';

  @override
  String get downloadFailedHint => 'Download failed. Tap Resume to retry';

  @override
  String get resume => 'Resume';

  @override
  String get view => 'View';

  @override
  String get downloadDelete => 'Delete download';

  @override
  String get downloadNotFound => 'Download record not found';

  @override
  String get downloadNoChapters => 'No chapters downloaded yet';

  @override
  String get downloadTextAndImages => 'Text + images';

  @override
  String get downloadTextOnly => 'Text only';

  @override
  String get downloadNotDownloaded => 'Not downloaded';

  @override
  String get placeholderText => 'text';

  @override
  String get emojiTabTieba => 'Tieba';

  @override
  String get emojiTabSina => 'Sina';

  @override
  String get ok => 'OK';

  @override
  String get gachaFailed => 'Gacha failed';

  @override
  String get gachaFailedRetry => 'Gacha failed. Try again later';

  @override
  String get gachaResult => 'Gacha result';

  @override
  String get gachaDone => 'Draw complete';

  @override
  String get back => 'Back';

  @override
  String get notice => 'Notice';

  @override
  String get gotIt => 'Got it';

  @override
  String get gachaPool => 'Gacha pool';

  @override
  String get gachaNoPool => 'No gacha pools';

  @override
  String get gachaDrawTen => '10x draw';

  @override
  String get gachaDrawHundred => '100x draw';

  @override
  String get gachaDrawOne => 'single draw';

  @override
  String get gachaRecentRecords => 'Recent gacha records';

  @override
  String get wishingRecentRecords => 'Recent wish records';

  @override
  String get wishingRecords => 'Wish records';

  @override
  String get gachaRecords => 'Gacha records';

  @override
  String get wishingOffer => 'Offer coins';

  @override
  String get wishingCoinCount => 'Coins to offer (0-10)';

  @override
  String get wishingCoinHint => 'None by default, up to 10 coins';

  @override
  String get wishingCoinInvalid => 'The offering must be between 0 and 10';

  @override
  String get wishingFailed => 'Wish failed';

  @override
  String get wishingFailedRetry => 'Wish failed. Try again later';

  @override
  String get wishingResult => 'Wish result';

  @override
  String get wishingPool => 'Wishing pond';

  @override
  String get wishing => 'Wish';

  @override
  String get fortuneGreatBlessing => 'Great blessing';

  @override
  String get fortuneBlessing => 'Blessing';

  @override
  String get fortuneFutureBlessing => 'Future blessing';

  @override
  String get fortuneSmallBlessing => 'Small blessing';

  @override
  String get fortuneFutureSmallBlessing => 'Future small blessing';

  @override
  String get fortuneCurse => 'Curse';

  @override
  String get buy => 'Buy';

  @override
  String get buyFailed => 'Purchase failed';

  @override
  String get buySuccess => 'Purchased';

  @override
  String get buyFailedRetry => 'Purchase failed. Try again later';

  @override
  String get shopEmpty => 'No items found';

  @override
  String get shopItemName => 'Item name';

  @override
  String get historyPlayRecords => 'Play history';

  @override
  String get historyNoPlayRecords => 'No play history';

  @override
  String get profileSettings => 'Profile settings';

  @override
  String get siteFeatures => 'Site features';

  @override
  String get downloadChapters => 'Download chapters';

  @override
  String get downloadContent => 'Content:';

  @override
  String get downloadNoneAvailable => 'No chapters available to download';

  @override
  String get downloadStart => 'Start download';

  @override
  String get blocked => 'Blocked';

  @override
  String get blockedThisNovel => 'This novel is blocked';

  @override
  String get blockedHint => 'Unblock it to view it again.';

  @override
  String get unblock => 'Unblock';

  @override
  String get downloadAdded => 'Added to downloads';

  @override
  String get downloadAlreadyDone => 'These chapters are already downloaded';

  @override
  String get downloadAddFailed => 'Could not add to downloads';

  @override
  String get rankingEmpty => 'No ranking data';

  @override
  String get rewardTaxFormula => '1 + 1% × principal';

  @override
  String get blockList => 'Block list';

  @override
  String get done => 'Done';

  @override
  String get blockListEmpty => 'No blocked novels yet';

  @override
  String get unknownAuthor => 'Unknown author';

  @override
  String get cacheCardHint => 'See what each cache uses and clear it as needed';

  @override
  String get cacheDatabase => 'Database (shelf/progress)';

  @override
  String get cacheNotClearable => 'Can\'t be cleared';

  @override
  String get uiFont => 'Interface font';

  @override
  String get uiFontUseReader => 'Use the custom reading font';

  @override
  String get uiFontImported => 'Imported interface font';

  @override
  String get uiFontNoReaderFont => '(No reading font imported yet)';

  @override
  String get uiFontImport => 'Import an interface font file (.ttf / .otf)';

  @override
  String get uiFontRemove => 'Delete the imported interface font';

  @override
  String get itemMegaphone => 'Megaphone';

  @override
  String get userId => 'User ID';

  @override
  String get messageContent => 'Message';

  @override
  String get itemRename => 'Rename';

  @override
  String get itemNewName => 'New name';

  @override
  String get itemCurseTarget => 'User ID to curse';

  @override
  String get itemBuyNovelId => 'Novel ID to buy';

  @override
  String get novelIdLabel => 'Novel ID';

  @override
  String get itemMysteryBox => 'Mysterious gift box';

  @override
  String get webBack => 'Go back';

  @override
  String get webForward => 'Go forward';

  @override
  String get webOpenInBrowser => 'Open in browser';

  @override
  String get forumStatusLoading => 'Loading forum status…';

  @override
  String get forumInfoFailed => 'Could not load the forum';

  @override
  String get actionFailed => 'Action failed';

  @override
  String get collected => 'Collected';

  @override
  String get uncollected => 'Removed from collection';

  @override
  String get collectStatusLoading => 'Loading collection status…';

  @override
  String get collectStatusFailed => 'Could not load collection status';

  @override
  String get blockThisNovel => 'Block this novel';

  @override
  String get blockFailed => 'Could not block';

  @override
  String get noUpdates => 'No updates';

  @override
  String get allNovels => 'All novels';

  @override
  String get lightNovels => 'Light novels';

  @override
  String get rankingNovel => 'Novel ranking';

  @override
  String get rankingForum => 'Forum ranking';

  @override
  String get rankingTranslator => 'Translator ranking';

  @override
  String get rankingAuthor => 'Author ranking';

  @override
  String get rankingIdol => 'Idol ranking';

  @override
  String get rankingTycoon => 'Tycoon ranking';

  @override
  String get rankingNegative => 'Debtor ranking';

  @override
  String get rankingBattle => 'Battle ranking';

  @override
  String get shopItems => 'Item shop';

  @override
  String get shopStyles => 'Style shop';

  @override
  String get timeJustNow => 'just now';

  @override
  String get timeYesterday => 'yesterday';

  @override
  String get uploadFailed => 'Upload failed';

  @override
  String get notLoggedIn => 'Not logged in, or the session has expired';

  @override
  String get ratingTooLong => 'Too many characters';

  @override
  String get ratingNoPermission => 'Insufficient permission';

  @override
  String get ratingNoBalance => 'Insufficient balance';

  @override
  String get ratingTooLarge => 'The amount is too large';

  @override
  String get ratingDailyLimit => 'Daily limit exceeded';

  @override
  String get ratingUnknown => 'Unknown error';

  @override
  String get filterOrderCollections => 'Sort by collections';

  @override
  String get filterOrderWords => 'Sort by length';

  @override
  String get filterOrderUpdated => 'Sort by update time';

  @override
  String get tokenLikeFailed =>
      'Could not get a like token. Please reopen the page';

  @override
  String get tokenCommentFailed =>
      'Could not get a comment token. Please reopen the page';

  @override
  String get tokenUploadFailed => 'Could not get an upload token';

  @override
  String get avatarNotSaved => 'The avatar was not saved. Please try again';

  @override
  String get avatarSaveUnconfirmed =>
      'Could not confirm the avatar was saved. Please try again';

  @override
  String get backupInvalidFormat => 'Invalid backup format';

  @override
  String get backupWrongPassword => 'Wrong password or corrupted data';

  @override
  String get novelIndex => 'Works index';

  @override
  String get updateInstallRejected =>
      'The system did not accept the install request';

  @override
  String get updateNoApp => 'No app can open this file';

  @override
  String get updateOpenUnsupported =>
      'Opening files is not supported on this platform';

  @override
  String get loginDiagnostics => 'Login diagnostics';

  @override
  String get copyAndClose => 'Copy and close';

  @override
  String get cacheBackgroundImages => 'Background images';

  @override
  String get cacheFonts => 'Font cache';

  @override
  String downloadProgress(Object done, Object total) {
    return '$done/$total chapters downloaded';
  }

  @override
  String downloadCurrent(Object title) {
    return 'Current: $title';
  }

  @override
  String downloadDeleteConfirm(Object title) {
    return 'Delete \"$title\" with its downloaded chapters and images?';
  }

  @override
  String chapterFallback(Object id) {
    return 'Chapter $id';
  }

  @override
  String gachaConfirm(Object coins, Object draw) {
    return 'Spend $coins coins on this draw ($draw)?';
  }

  @override
  String buyConfirm(Object name, Object price, Object quantity) {
    return 'Buy \"$name\"?\nQuantity: $quantity  Price: $price';
  }

  @override
  String shopBalance(Object balance) {
    return 'Balance: $balance';
  }

  @override
  String shopMemo(Object memo) {
    return 'Seller note: $memo';
  }

  @override
  String shopItemInfo(Object price, Object quantity) {
    return 'Quantity: $quantity  Price: $price';
  }

  @override
  String downloadSelected(Object selected, Object total) {
    return '$selected/$total chapters selected';
  }

  @override
  String blockedNovelTitle(Object title) {
    return '\"$title\" is blocked';
  }

  @override
  String blockListCount(Object count) {
    return 'Blocked novels: $count';
  }

  @override
  String unblockedCount(Object count) {
    return 'Unblocked novels: $count';
  }

  @override
  String unblockCount(Object count) {
    return 'Unblock ($count)';
  }

  @override
  String blockedNovelDone(Object title) {
    return 'Blocked \"$title\"';
  }

  @override
  String timeMinutesAgo(Object count) {
    return '$count min ago';
  }

  @override
  String timeHoursAgo(Object count) {
    return '$count h ago';
  }

  @override
  String timeDaysAgo(Object count) {
    return '$count d ago';
  }

  @override
  String timeMonthsAgo(Object count) {
    return '$count mo ago';
  }

  @override
  String timeYearsAgo(Object count) {
    return '$count y ago';
  }

  @override
  String downloadNotificationOne(Object title) {
    return 'Downloading \"$title\"';
  }

  @override
  String downloadNotificationMany(Object count) {
    return 'Downloading $count novels';
  }

  @override
  String historyUntitledAnnouncement(Object id) {
    return 'Announcement $id';
  }

  @override
  String historyUntitledForum(Object id) {
    return 'Forum $id';
  }

  @override
  String historyUntitledPost(Object id) {
    return 'Post $id';
  }

  @override
  String autostartWriteFailed(Object detail) {
    return 'Could not write the Windows startup entry: $detail';
  }

  @override
  String waitSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String paidCost(Object cost) {
    return 'Paid $cost';
  }

  @override
  String daysCount(Object days) {
    return '$days d';
  }

  @override
  String get profile => 'Profile';

  @override
  String get postsLoadFailed => 'Could not load posts.';

  @override
  String get followed => 'Followed.';

  @override
  String get unfollowed => 'Unfollowed.';

  @override
  String get userActionFailed => 'Action failed.';

  @override
  String get tipSent => 'Tip sent.';

  @override
  String get tipFailed => 'Tip failed.';

  @override
  String get badges => 'Badges';

  @override
  String get posts => 'Posts';

  @override
  String get profileFollowing => 'Following';

  @override
  String get profileBooks => 'Books';

  @override
  String get noBadges => 'No badges';

  @override
  String get exp => 'EXP';

  @override
  String get profileDays => 'Days';

  @override
  String get tip => 'Tip';

  @override
  String get unfollow => 'Unfollow';

  @override
  String get followUser => 'Follow';

  @override
  String get noPosts => 'No posts';

  @override
  String get noMorePosts => 'No more posts';

  @override
  String get tapToLoadMore => 'Load more';

  @override
  String get noUsers => 'No users';

  @override
  String get noBooks => 'No books';

  @override
  String get translatedNovels => 'Translated novels';

  @override
  String get originalNovels => 'Original novels';

  @override
  String get imageUnreadable => 'Could not read this image.';

  @override
  String get cropFailed => 'Cropping failed. Please try again.';

  @override
  String get cropAvatar => 'Crop avatar';

  @override
  String get cropDone => 'Done';

  @override
  String get cropHint =>
      'Drag to position, pinch or scroll to zoom. The circle is the avatar area.';

  @override
  String get avatarUploadFailed =>
      'Could not upload the avatar. Please try again.';

  @override
  String get avatarSaveFailed => 'Could not save the avatar. Please try again.';

  @override
  String get profileNameHint =>
      'Username and name are managed by the site. The app can currently only change your avatar.';

  @override
  String get changeAvatar => 'Change avatar';

  @override
  String get name => 'Name';

  @override
  String get saving => 'Saving…';

  @override
  String get avatarPickFirst => 'Pick and crop a new avatar before submitting.';

  @override
  String get messageField => 'Message';

  @override
  String get systemNotices => 'System notices';

  @override
  String get noUnreadMessages => 'No unread messages';

  @override
  String get noMessages => 'No messages';

  @override
  String get noMoreMessages => 'No more messages';

  @override
  String get markedAllAsRead => 'Marked all as read';

  @override
  String get messages => 'Messages';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get showAll => 'Show all';

  @override
  String get unreadOnly => 'Unread only';

  @override
  String get briefLinkNoWebView =>
      'This build has no WebView. In-app link opening is unavailable; please install the WebView build.';

  @override
  String get includeFontsInBackup => 'Include fonts in backup';

  @override
  String get backupFontsOmitted => 'Fonts are omitted when unchecked';

  @override
  String get accent => 'Accent';

  @override
  String get customColor => 'Custom color';

  @override
  String get restartToApply => 'Restart the app to apply this change';

  @override
  String get hdsNavTitle => 'HarmonyOS immersive navigation bar';

  @override
  String get hdsNavHint =>
      'Use the native floating HarmonyOS tab bar with immersive light\nRequires HarmonyOS 6.1.0+ (API 23+); restart to apply';

  @override
  String get loginPageFailed =>
      'Could not load the login page. Please try again.';

  @override
  String get loginNoCookies =>
      'No login cookies were found. Please finish signing in first.';

  @override
  String get loginSaveFailed => 'Could not save your login. Please try again.';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get saveLogin => 'Save login';

  @override
  String get loginFieldsEmpty => 'Enter your username and password';

  @override
  String get loginFormMissing => 'Login form was not found. Please try again.';

  @override
  String get loginInitFailed =>
      'Could not initialize the login browser. Please try again.';

  @override
  String get register => 'Register';

  @override
  String get resetPassword => 'Reset password';

  @override
  String get networkErrorPleaseTryAgain => 'Network error. Please try again.';

  @override
  String get enterYourEmail => 'Enter your email.';

  @override
  String get invalidEmailAddress => 'Invalid email address.';

  @override
  String get verificationTimeout => 'Verification timed out. Please try again.';

  @override
  String get codeSent => 'Code sent.';

  @override
  String get couldNotSendTheCode => 'Could not send the code.';

  @override
  String get enterYourAccount => 'Enter your account.';

  @override
  String get fillInAllFields => 'Fill in all fields.';

  @override
  String get passwordMismatch => 'The passwords do not match.';

  @override
  String get registered => 'Registered.';

  @override
  String get registrationFailed => 'Registration failed.';

  @override
  String get fillInAllResetFields => 'Fill in all reset fields.';

  @override
  String get passwordReset => 'Password reset.';

  @override
  String get passwordResetFailed => 'Password reset failed.';

  @override
  String get loginTimeout => 'Login timed out. Please try again.';

  @override
  String get loginCookiesMissing =>
      'Login succeeded but login cookies were not found. Please try again.';

  @override
  String get activationCodeOptional => 'Activation code (optional)';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get nickname => 'Nickname';

  @override
  String get email => 'Email';

  @override
  String get activationCode => 'Activation code';

  @override
  String get getActivationCode => 'Get code';

  @override
  String get repeatPassword => 'Repeat password';

  @override
  String get account => 'Account';

  @override
  String get verificationCode => 'Code';

  @override
  String get getVerificationCode => 'Get code';

  @override
  String get newPassword => 'New password';

  @override
  String get signUp => 'Sign up';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get goToSignUp => 'Sign up';

  @override
  String get goToLogin => 'Go to login';

  @override
  String get verificationReloadFailed =>
      'Could not reload verification. Please try again.';

  @override
  String get cloudflareVerification => 'Cloudflare verification';

  @override
  String get reloadVerification => 'Reload verification';

  @override
  String get webviewLogin => 'WebView login';

  @override
  String get noNotes => '(no notes)';

  @override
  String get failedToLoadChangelog => 'Failed to load changelog';

  @override
  String get noChangelogYet => 'No changelog yet';
}
