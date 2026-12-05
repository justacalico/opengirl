// coverage:ignore-file

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('en', 'GB'),
    Locale('ga'),
    Locale('ru'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ];

  /// Application name
  ///
  /// In en_GB, this message translates to:
  /// **'Opengirl'**
  String get appTitle;

  /// No description provided for @navSource.
  ///
  /// In en_GB, this message translates to:
  /// **'Source'**
  String get navSource;

  /// No description provided for @navDestination.
  ///
  /// In en_GB, this message translates to:
  /// **'Destination'**
  String get navDestination;

  /// No description provided for @navInstall.
  ///
  /// In en_GB, this message translates to:
  /// **'Install'**
  String get navInstall;

  /// No description provided for @navSettings.
  ///
  /// In en_GB, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @sourceTitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Choose the repack folder'**
  String get sourceTitle;

  /// No description provided for @sourceSubtitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Point Opengirl at the folder containing setup.exe and the fg-*.bin volumes.'**
  String get sourceSubtitle;

  /// No description provided for @repackFolderLabel.
  ///
  /// In en_GB, this message translates to:
  /// **'Repack folder'**
  String get repackFolderLabel;

  /// No description provided for @repackFolderHint.
  ///
  /// In en_GB, this message translates to:
  /// **'/path/to/repack'**
  String get repackFolderHint;

  /// No description provided for @browseForFolder.
  ///
  /// In en_GB, this message translates to:
  /// **'Browse…'**
  String get browseForFolder;

  /// No description provided for @scan.
  ///
  /// In en_GB, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @rescan.
  ///
  /// In en_GB, this message translates to:
  /// **'Rescan'**
  String get rescan;

  /// No description provided for @scanning.
  ///
  /// In en_GB, this message translates to:
  /// **'Scanning…'**
  String get scanning;

  /// No description provided for @scanFailed.
  ///
  /// In en_GB, this message translates to:
  /// **'Could not scan this folder'**
  String get scanFailed;

  /// No description provided for @validRepack.
  ///
  /// In en_GB, this message translates to:
  /// **'Repack detected'**
  String get validRepack;

  /// No description provided for @invalidRepack.
  ///
  /// In en_GB, this message translates to:
  /// **'No supported repack found'**
  String get invalidRepack;

  /// No description provided for @setupFound.
  ///
  /// In en_GB, this message translates to:
  /// **'Installer found'**
  String get setupFound;

  /// No description provided for @setupMissing.
  ///
  /// In en_GB, this message translates to:
  /// **'setup.exe is missing'**
  String get setupMissing;

  /// No description provided for @archivesFound.
  ///
  /// In en_GB, this message translates to:
  /// **'{count} archive volumes'**
  String archivesFound(int count);

  /// No description provided for @checksumsFound.
  ///
  /// In en_GB, this message translates to:
  /// **'{count} checksum files'**
  String checksumsFound(int count);

  /// No description provided for @compressedSize.
  ///
  /// In en_GB, this message translates to:
  /// **'{size} packed'**
  String compressedSize(String size);

  /// No description provided for @analysisReady.
  ///
  /// In en_GB, this message translates to:
  /// **'{files} files, about {size} unpacked'**
  String analysisReady(int files, String size);

  /// No description provided for @engineReady.
  ///
  /// In en_GB, this message translates to:
  /// **'Extraction engine ready'**
  String get engineReady;

  /// No description provided for @engineMissing.
  ///
  /// In en_GB, this message translates to:
  /// **'Extraction engine unavailable'**
  String get engineMissing;

  /// No description provided for @wineReady.
  ///
  /// In en_GB, this message translates to:
  /// **'Wine: {version}'**
  String wineReady(String version);

  /// No description provided for @wineMissing.
  ///
  /// In en_GB, this message translates to:
  /// **'Wine with WoW64 support was not found'**
  String get wineMissing;

  /// No description provided for @wineNotNeeded.
  ///
  /// In en_GB, this message translates to:
  /// **'Native Windows extraction'**
  String get wineNotNeeded;

  /// No description provided for @pathEncodingWarning.
  ///
  /// In en_GB, this message translates to:
  /// **'Use a plain ASCII path; the extractor cannot handle some Unicode paths'**
  String get pathEncodingWarning;

  /// No description provided for @selectValidFirst.
  ///
  /// In en_GB, this message translates to:
  /// **'Choose a valid repack folder first'**
  String get selectValidFirst;

  /// No description provided for @destinationTitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Choose where to install'**
  String get destinationTitle;

  /// No description provided for @destinationSubtitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Pick the folder that should receive the unpacked game. Empty folders are safest.'**
  String get destinationSubtitle;

  /// No description provided for @destinationFolderLabel.
  ///
  /// In en_GB, this message translates to:
  /// **'Installation folder'**
  String get destinationFolderLabel;

  /// No description provided for @destinationHint.
  ///
  /// In en_GB, this message translates to:
  /// **'/path/to/install'**
  String get destinationHint;

  /// No description provided for @overwriteExisting.
  ///
  /// In en_GB, this message translates to:
  /// **'Allow installing into a non-empty folder'**
  String get overwriteExisting;

  /// No description provided for @freeSpace.
  ///
  /// In en_GB, this message translates to:
  /// **'{size} free'**
  String freeSpace(String size);

  /// No description provided for @unknownSpace.
  ///
  /// In en_GB, this message translates to:
  /// **'Free space unknown'**
  String get unknownSpace;

  /// No description provided for @requiredSpace.
  ///
  /// In en_GB, this message translates to:
  /// **'About {size} required'**
  String requiredSpace(String size);

  /// No description provided for @destinationInvalid.
  ///
  /// In en_GB, this message translates to:
  /// **'Choose a writable installation folder'**
  String get destinationInvalid;

  /// No description provided for @destinationNotEmpty.
  ///
  /// In en_GB, this message translates to:
  /// **'Destination is not empty'**
  String get destinationNotEmpty;

  /// No description provided for @installTitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Ready to install'**
  String get installTitle;

  /// No description provided for @installSubtitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Opengirl verifies the volumes, unpacks them with the repack\'s own decoder and checks the finished files.'**
  String get installSubtitle;

  /// No description provided for @startInstallation.
  ///
  /// In en_GB, this message translates to:
  /// **'Install'**
  String get startInstallation;

  /// No description provided for @cancelInstallation.
  ///
  /// In en_GB, this message translates to:
  /// **'Cancel'**
  String get cancelInstallation;

  /// No description provided for @restartInstallation.
  ///
  /// In en_GB, this message translates to:
  /// **'Install again'**
  String get restartInstallation;

  /// No description provided for @openDestination.
  ///
  /// In en_GB, this message translates to:
  /// **'Open folder'**
  String get openDestination;

  /// No description provided for @statusReady.
  ///
  /// In en_GB, this message translates to:
  /// **'Ready'**
  String get statusReady;

  /// No description provided for @statusPreparing.
  ///
  /// In en_GB, this message translates to:
  /// **'Preparing'**
  String get statusPreparing;

  /// No description provided for @statusListing.
  ///
  /// In en_GB, this message translates to:
  /// **'Reading archives'**
  String get statusListing;

  /// No description provided for @statusChecking.
  ///
  /// In en_GB, this message translates to:
  /// **'Verifying volumes'**
  String get statusChecking;

  /// No description provided for @statusExtracting.
  ///
  /// In en_GB, this message translates to:
  /// **'Extracting'**
  String get statusExtracting;

  /// No description provided for @statusVerifying.
  ///
  /// In en_GB, this message translates to:
  /// **'Verifying files'**
  String get statusVerifying;

  /// No description provided for @statusComplete.
  ///
  /// In en_GB, this message translates to:
  /// **'Complete'**
  String get statusComplete;

  /// No description provided for @statusFailed.
  ///
  /// In en_GB, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @statusCancelled.
  ///
  /// In en_GB, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @progressFiles.
  ///
  /// In en_GB, this message translates to:
  /// **'{done} of {total} files'**
  String progressFiles(int done, int total);

  /// No description provided for @progressUnknown.
  ///
  /// In en_GB, this message translates to:
  /// **'Working…'**
  String get progressUnknown;

  /// No description provided for @currentFile.
  ///
  /// In en_GB, this message translates to:
  /// **'Current: {file}'**
  String currentFile(String file);

  /// No description provided for @logTitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Installer log'**
  String get logTitle;

  /// No description provided for @noLogs.
  ///
  /// In en_GB, this message translates to:
  /// **'No output yet'**
  String get noLogs;

  /// No description provided for @copyLogs.
  ///
  /// In en_GB, this message translates to:
  /// **'Copy log'**
  String get copyLogs;

  /// No description provided for @copied.
  ///
  /// In en_GB, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @installCompleteTitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Installation complete'**
  String get installCompleteTitle;

  /// No description provided for @installCompleteBody.
  ///
  /// In en_GB, this message translates to:
  /// **'Everything unpacked and passed verification.'**
  String get installCompleteBody;

  /// No description provided for @installFailedTitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Installation failed'**
  String get installFailedTitle;

  /// No description provided for @installFailedBody.
  ///
  /// In en_GB, this message translates to:
  /// **'Review the log, fix the problem and try again.'**
  String get installFailedBody;

  /// No description provided for @installCancelledTitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Installation cancelled'**
  String get installCancelledTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en_GB, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @language.
  ///
  /// In en_GB, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en_GB, this message translates to:
  /// **'System'**
  String get systemDefault;

  /// No description provided for @traditionalEnglish.
  ///
  /// In en_GB, this message translates to:
  /// **'Traditional English'**
  String get traditionalEnglish;

  /// No description provided for @appearance.
  ///
  /// In en_GB, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In en_GB, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en_GB, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en_GB, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @engineSection.
  ///
  /// In en_GB, this message translates to:
  /// **'Extraction'**
  String get engineSection;

  /// No description provided for @bundledEngine.
  ///
  /// In en_GB, this message translates to:
  /// **'Bundled fitgirl-extractor {version}'**
  String bundledEngine(String version);

  /// No description provided for @refreshDiagnostics.
  ///
  /// In en_GB, this message translates to:
  /// **'Refresh diagnostics'**
  String get refreshDiagnostics;

  /// No description provided for @updatesSection.
  ///
  /// In en_GB, this message translates to:
  /// **'Updates'**
  String get updatesSection;

  /// No description provided for @checkForUpdates.
  ///
  /// In en_GB, this message translates to:
  /// **'Check for updates'**
  String get checkForUpdates;

  /// No description provided for @checkingForUpdates.
  ///
  /// In en_GB, this message translates to:
  /// **'Checking for updates…'**
  String get checkingForUpdates;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en_GB, this message translates to:
  /// **'Could not check for updates'**
  String get updateCheckFailed;

  /// No description provided for @upToDate.
  ///
  /// In en_GB, this message translates to:
  /// **'Opengirl is up to date'**
  String get upToDate;

  /// No description provided for @updateAvailableBanner.
  ///
  /// In en_GB, this message translates to:
  /// **'Version {version} is available'**
  String updateAvailableBanner(String version);

  /// No description provided for @currentVersion.
  ///
  /// In en_GB, this message translates to:
  /// **'Current version {version}'**
  String currentVersion(String version);

  /// No description provided for @viewRelease.
  ///
  /// In en_GB, this message translates to:
  /// **'View release'**
  String get viewRelease;

  /// No description provided for @viewAllReleases.
  ///
  /// In en_GB, this message translates to:
  /// **'All releases'**
  String get viewAllReleases;

  /// No description provided for @about.
  ///
  /// In en_GB, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutBody.
  ///
  /// In en_GB, this message translates to:
  /// **'Opengirl installs FitGirl-style repacks with a small, fast installer. It verifies the archive volumes, drives the decoder shipped inside each repack, shows exactly what is happening and checks the finished files.'**
  String get aboutBody;

  /// No description provided for @confirm.
  ///
  /// In en_GB, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en_GB, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en_GB, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @back.
  ///
  /// In en_GB, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @ok.
  ///
  /// In en_GB, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @continueLabel.
  ///
  /// In en_GB, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @selectedFolder.
  ///
  /// In en_GB, this message translates to:
  /// **'{path}'**
  String selectedFolder(String path);

  /// No description provided for @missingVolumes.
  ///
  /// In en_GB, this message translates to:
  /// **'{count} listed volumes are missing'**
  String missingVolumes(int count);

  /// No description provided for @optionalVolumesMissing.
  ///
  /// In en_GB, this message translates to:
  /// **'{count} optional volumes are missing'**
  String optionalVolumesMissing(int count);

  /// No description provided for @folderNotWritable.
  ///
  /// In en_GB, this message translates to:
  /// **'Folder is not writable'**
  String get folderNotWritable;

  /// No description provided for @engineVersionUnknown.
  ///
  /// In en_GB, this message translates to:
  /// **'unknown'**
  String get engineVersionUnknown;

  /// No description provided for @desktopOnly.
  ///
  /// In en_GB, this message translates to:
  /// **'Desktop only'**
  String get desktopOnly;

  /// No description provided for @fixedSizeWindow.
  ///
  /// In en_GB, this message translates to:
  /// **'The installer window is fixed at 960 × 640'**
  String get fixedSizeWindow;

  /// No description provided for @extractionEngineCredit.
  ///
  /// In en_GB, this message translates to:
  /// **'Extraction is performed by the GPL-licensed fitgirl-extractor engine bundled with Opengirl.'**
  String get extractionEngineCredit;

  /// No description provided for @sourceStepHint.
  ///
  /// In en_GB, this message translates to:
  /// **'A valid folder has setup.exe and at least one fg-*.bin archive.'**
  String get sourceStepHint;

  /// No description provided for @destinationStepHint.
  ///
  /// In en_GB, this message translates to:
  /// **'The game can need far more space than the packed download.'**
  String get destinationStepHint;

  /// No description provided for @installStepHint.
  ///
  /// In en_GB, this message translates to:
  /// **'Keep this window open while files are verified and unpacked.'**
  String get installStepHint;

  /// No description provided for @clearLogs.
  ///
  /// In en_GB, this message translates to:
  /// **'Clear'**
  String get clearLogs;

  /// No description provided for @volumeList.
  ///
  /// In en_GB, this message translates to:
  /// **'Volumes'**
  String get volumeList;

  /// No description provided for @diagnostics.
  ///
  /// In en_GB, this message translates to:
  /// **'Diagnostics'**
  String get diagnostics;

  /// No description provided for @scanAgainWhenReady.
  ///
  /// In en_GB, this message translates to:
  /// **'Scan again when the folder is ready'**
  String get scanAgainWhenReady;

  /// No description provided for @continueToDestination.
  ///
  /// In en_GB, this message translates to:
  /// **'Continue to destination'**
  String get continueToDestination;

  /// No description provided for @continueToInstall.
  ///
  /// In en_GB, this message translates to:
  /// **'Continue to install'**
  String get continueToInstall;

  /// No description provided for @backToSource.
  ///
  /// In en_GB, this message translates to:
  /// **'Back to source'**
  String get backToSource;

  /// No description provided for @backToDestination.
  ///
  /// In en_GB, this message translates to:
  /// **'Back to destination'**
  String get backToDestination;

  /// No description provided for @installationLogEmpty.
  ///
  /// In en_GB, this message translates to:
  /// **'The extractor has not written anything yet.'**
  String get installationLogEmpty;

  /// No description provided for @cancelledByUser.
  ///
  /// In en_GB, this message translates to:
  /// **'Cancelled by user'**
  String get cancelledByUser;

  /// No description provided for @processExited.
  ///
  /// In en_GB, this message translates to:
  /// **'Process exited with code {code}'**
  String processExited(int code);

  /// No description provided for @couldNotOpenDestination.
  ///
  /// In en_GB, this message translates to:
  /// **'Could not open the destination folder'**
  String get couldNotOpenDestination;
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
      <String>['en', 'ga', 'ru', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'GB':
            return AppLocalizationsEnGb();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ga':
      return AppLocalizationsGa();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
