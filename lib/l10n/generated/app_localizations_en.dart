// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Opengirl';

  @override
  String get navSource => 'Source';

  @override
  String get navDestination => 'Destination';

  @override
  String get navInstall => 'Install';

  @override
  String get navSettings => 'Settings';

  @override
  String get sourceTitle => 'Choose the repack folder';

  @override
  String get sourceSubtitle =>
      'Point Opengirl at the folder containing setup.exe and the fg-*.bin volumes.';

  @override
  String get repackFolderLabel => 'Repack folder';

  @override
  String get repackFolderHint => '/path/to/repack';

  @override
  String get browseForFolder => 'Browse…';

  @override
  String get scan => 'Scan';

  @override
  String get rescan => 'Rescan';

  @override
  String get scanning => 'Scanning…';

  @override
  String get scanFailed => 'Could not scan this folder';

  @override
  String get validRepack => 'Repack detected';

  @override
  String get invalidRepack => 'No supported repack found';

  @override
  String get setupFound => 'Installer found';

  @override
  String get setupMissing => 'setup.exe is missing';

  @override
  String archivesFound(int count) {
    return '$count archive volumes';
  }

  @override
  String checksumsFound(int count) {
    return '$count checksum files';
  }

  @override
  String compressedSize(String size) {
    return '$size packed';
  }

  @override
  String analysisReady(int files, String size) {
    return '$files files, about $size unpacked';
  }

  @override
  String get engineReady => 'Extraction engine ready';

  @override
  String get engineMissing => 'Extraction engine unavailable';

  @override
  String wineReady(String version) {
    return 'Wine: $version';
  }

  @override
  String get wineMissing => 'Wine with WoW64 support was not found';

  @override
  String get wineNotNeeded => 'Native Windows extraction';

  @override
  String get pathEncodingWarning =>
      'Use a plain ASCII path; the extractor cannot handle some Unicode paths';

  @override
  String get selectValidFirst => 'Choose a valid repack folder first';

  @override
  String get destinationTitle => 'Choose where to install';

  @override
  String get destinationSubtitle =>
      'Pick the folder that should receive the unpacked game. Empty folders are safest.';

  @override
  String get destinationFolderLabel => 'Installation folder';

  @override
  String get destinationHint => '/path/to/install';

  @override
  String get overwriteExisting => 'Allow installing into a non-empty folder';

  @override
  String freeSpace(String size) {
    return '$size free';
  }

  @override
  String get unknownSpace => 'Free space unknown';

  @override
  String requiredSpace(String size) {
    return 'About $size required';
  }

  @override
  String get destinationInvalid => 'Choose a writable installation folder';

  @override
  String get destinationNotEmpty => 'Destination is not empty';

  @override
  String get installTitle => 'Ready to install';

  @override
  String get installSubtitle =>
      'Opengirl verifies the volumes, unpacks them with the repack\'s own decoder and checks the finished files.';

  @override
  String get startInstallation => 'Install';

  @override
  String get cancelInstallation => 'Cancel';

  @override
  String get restartInstallation => 'Install again';

  @override
  String get openDestination => 'Open folder';

  @override
  String get statusReady => 'Ready';

  @override
  String get statusPreparing => 'Preparing';

  @override
  String get statusListing => 'Reading archives';

  @override
  String get statusChecking => 'Verifying volumes';

  @override
  String get statusExtracting => 'Extracting';

  @override
  String get statusVerifying => 'Verifying files';

  @override
  String get statusComplete => 'Complete';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String progressFiles(int done, int total) {
    return '$done of $total files';
  }

  @override
  String get progressUnknown => 'Working…';

  @override
  String currentFile(String file) {
    return 'Current: $file';
  }

  @override
  String get logTitle => 'Installer log';

  @override
  String get noLogs => 'No output yet';

  @override
  String get copyLogs => 'Copy log';

  @override
  String get copied => 'Copied';

  @override
  String get installCompleteTitle => 'Installation complete';

  @override
  String get installCompleteBody =>
      'Everything unpacked and passed verification.';

  @override
  String get installFailedTitle => 'Installation failed';

  @override
  String get installFailedBody =>
      'Review the log, fix the problem and try again.';

  @override
  String get installCancelledTitle => 'Installation cancelled';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System';

  @override
  String get traditionalEnglish => 'Traditional English';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get engineSection => 'Extraction';

  @override
  String bundledEngine(String version) {
    return 'Bundled fitgirl-extractor $version';
  }

  @override
  String get refreshDiagnostics => 'Refresh diagnostics';

  @override
  String get updatesSection => 'Updates';

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get checkingForUpdates => 'Checking for updates…';

  @override
  String get updateCheckFailed => 'Could not check for updates';

  @override
  String get upToDate => 'Opengirl is up to date';

  @override
  String updateAvailableBanner(String version) {
    return 'Version $version is available';
  }

  @override
  String currentVersion(String version) {
    return 'Current version $version';
  }

  @override
  String get viewRelease => 'View release';

  @override
  String get viewAllReleases => 'All releases';

  @override
  String get about => 'About';

  @override
  String get aboutBody =>
      'Opengirl installs FitGirl-style repacks with a small, fast installer. It verifies the archive volumes, drives the decoder shipped inside each repack, shows exactly what is happening and checks the finished files.';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get ok => 'OK';

  @override
  String get continueLabel => 'Continue';

  @override
  String selectedFolder(String path) {
    return '$path';
  }

  @override
  String missingVolumes(int count) {
    return '$count listed volumes are missing';
  }

  @override
  String optionalVolumesMissing(int count) {
    return '$count optional volumes are missing';
  }

  @override
  String get folderNotWritable => 'Folder is not writable';

  @override
  String get engineVersionUnknown => 'unknown';

  @override
  String get desktopOnly => 'Desktop only';

  @override
  String get fixedSizeWindow => 'The installer window is fixed at 960 × 640';

  @override
  String get extractionEngineCredit =>
      'Extraction is performed by the GPL-licensed fitgirl-extractor engine bundled with Opengirl.';

  @override
  String get sourceStepHint =>
      'A valid folder has setup.exe and at least one fg-*.bin archive.';

  @override
  String get destinationStepHint =>
      'The game can need far more space than the packed download.';

  @override
  String get installStepHint =>
      'Keep this window open while files are verified and unpacked.';

  @override
  String get clearLogs => 'Clear';

  @override
  String get volumeList => 'Volumes';

  @override
  String get diagnostics => 'Diagnostics';

  @override
  String get scanAgainWhenReady => 'Scan again when the folder is ready';

  @override
  String get continueToDestination => 'Continue to destination';

  @override
  String get continueToInstall => 'Continue to install';

  @override
  String get backToSource => 'Back to source';

  @override
  String get backToDestination => 'Back to destination';

  @override
  String get installationLogEmpty =>
      'The extractor has not written anything yet.';

  @override
  String get cancelledByUser => 'Cancelled by user';

  @override
  String processExited(int code) {
    return 'Process exited with code $code';
  }

  @override
  String get couldNotOpenDestination => 'Could not open the destination folder';
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

  @override
  String get appTitle => 'Opengirl';

  @override
  String get navSource => 'Source';

  @override
  String get navDestination => 'Destination';

  @override
  String get navInstall => 'Install';

  @override
  String get navSettings => 'Settings';

  @override
  String get sourceTitle => 'Choose the repack folder';

  @override
  String get sourceSubtitle =>
      'Point Opengirl at the folder containing setup.exe and the fg-*.bin volumes.';

  @override
  String get repackFolderLabel => 'Repack folder';

  @override
  String get repackFolderHint => '/path/to/repack';

  @override
  String get browseForFolder => 'Browse…';

  @override
  String get scan => 'Scan';

  @override
  String get rescan => 'Rescan';

  @override
  String get scanning => 'Scanning…';

  @override
  String get scanFailed => 'Could not scan this folder';

  @override
  String get validRepack => 'Repack detected';

  @override
  String get invalidRepack => 'No supported repack found';

  @override
  String get setupFound => 'Installer found';

  @override
  String get setupMissing => 'setup.exe is missing';

  @override
  String archivesFound(int count) {
    return '$count archive volumes';
  }

  @override
  String checksumsFound(int count) {
    return '$count checksum files';
  }

  @override
  String compressedSize(String size) {
    return '$size packed';
  }

  @override
  String analysisReady(int files, String size) {
    return '$files files, about $size unpacked';
  }

  @override
  String get engineReady => 'Extraction engine ready';

  @override
  String get engineMissing => 'Extraction engine unavailable';

  @override
  String wineReady(String version) {
    return 'Wine: $version';
  }

  @override
  String get wineMissing => 'Wine with WoW64 support was not found';

  @override
  String get wineNotNeeded => 'Native Windows extraction';

  @override
  String get pathEncodingWarning =>
      'Use a plain ASCII path; the extractor cannot handle some Unicode paths';

  @override
  String get selectValidFirst => 'Choose a valid repack folder first';

  @override
  String get destinationTitle => 'Choose where to install';

  @override
  String get destinationSubtitle =>
      'Pick the folder that should receive the unpacked game. Empty folders are safest.';

  @override
  String get destinationFolderLabel => 'Installation folder';

  @override
  String get destinationHint => '/path/to/install';

  @override
  String get overwriteExisting => 'Allow installing into a non-empty folder';

  @override
  String freeSpace(String size) {
    return '$size free';
  }

  @override
  String get unknownSpace => 'Free space unknown';

  @override
  String requiredSpace(String size) {
    return 'About $size required';
  }

  @override
  String get destinationInvalid => 'Choose a writable installation folder';

  @override
  String get destinationNotEmpty => 'Destination is not empty';

  @override
  String get installTitle => 'Ready to install';

  @override
  String get installSubtitle =>
      'Opengirl verifies the volumes, unpacks them with the repack\'s own decoder and checks the finished files.';

  @override
  String get startInstallation => 'Install';

  @override
  String get cancelInstallation => 'Cancel';

  @override
  String get restartInstallation => 'Install again';

  @override
  String get openDestination => 'Open folder';

  @override
  String get statusReady => 'Ready';

  @override
  String get statusPreparing => 'Preparing';

  @override
  String get statusListing => 'Reading archives';

  @override
  String get statusChecking => 'Verifying volumes';

  @override
  String get statusExtracting => 'Extracting';

  @override
  String get statusVerifying => 'Verifying files';

  @override
  String get statusComplete => 'Complete';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String progressFiles(int done, int total) {
    return '$done of $total files';
  }

  @override
  String get progressUnknown => 'Working…';

  @override
  String currentFile(String file) {
    return 'Current: $file';
  }

  @override
  String get logTitle => 'Installer log';

  @override
  String get noLogs => 'No output yet';

  @override
  String get copyLogs => 'Copy log';

  @override
  String get copied => 'Copied';

  @override
  String get installCompleteTitle => 'Installation complete';

  @override
  String get installCompleteBody =>
      'Everything unpacked and passed verification.';

  @override
  String get installFailedTitle => 'Installation failed';

  @override
  String get installFailedBody =>
      'Review the log, fix the problem and try again.';

  @override
  String get installCancelledTitle => 'Installation cancelled';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System';

  @override
  String get traditionalEnglish => 'Traditional English';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get engineSection => 'Extraction';

  @override
  String bundledEngine(String version) {
    return 'Bundled fitgirl-extractor $version';
  }

  @override
  String get refreshDiagnostics => 'Refresh diagnostics';

  @override
  String get updatesSection => 'Updates';

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get checkingForUpdates => 'Checking for updates…';

  @override
  String get updateCheckFailed => 'Could not check for updates';

  @override
  String get upToDate => 'Opengirl is up to date';

  @override
  String updateAvailableBanner(String version) {
    return 'Version $version is available';
  }

  @override
  String currentVersion(String version) {
    return 'Current version $version';
  }

  @override
  String get viewRelease => 'View release';

  @override
  String get viewAllReleases => 'All releases';

  @override
  String get about => 'About';

  @override
  String get aboutBody =>
      'Opengirl installs FitGirl-style repacks with a small, fast installer. It verifies the archive volumes, drives the decoder shipped inside each repack, shows exactly what is happening and checks the finished files.';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get ok => 'OK';

  @override
  String get continueLabel => 'Continue';

  @override
  String selectedFolder(String path) {
    return '$path';
  }

  @override
  String missingVolumes(int count) {
    return '$count listed volumes are missing';
  }

  @override
  String optionalVolumesMissing(int count) {
    return '$count optional volumes are missing';
  }

  @override
  String get folderNotWritable => 'Folder is not writable';

  @override
  String get engineVersionUnknown => 'unknown';

  @override
  String get desktopOnly => 'Desktop only';

  @override
  String get fixedSizeWindow => 'The installer window is fixed at 960 × 640';

  @override
  String get extractionEngineCredit =>
      'Extraction is performed by the GPL-licensed fitgirl-extractor engine bundled with Opengirl.';

  @override
  String get sourceStepHint =>
      'A valid folder has setup.exe and at least one fg-*.bin archive.';

  @override
  String get destinationStepHint =>
      'The game can need far more space than the packed download.';

  @override
  String get installStepHint =>
      'Keep this window open while files are verified and unpacked.';

  @override
  String get clearLogs => 'Clear';

  @override
  String get volumeList => 'Volumes';

  @override
  String get diagnostics => 'Diagnostics';

  @override
  String get scanAgainWhenReady => 'Scan again when the folder is ready';

  @override
  String get continueToDestination => 'Continue to destination';

  @override
  String get continueToInstall => 'Continue to install';

  @override
  String get backToSource => 'Back to source';

  @override
  String get backToDestination => 'Back to destination';

  @override
  String get installationLogEmpty =>
      'The extractor has not written anything yet.';

  @override
  String get cancelledByUser => 'Cancelled by user';

  @override
  String processExited(int code) {
    return 'Process exited with code $code';
  }

  @override
  String get couldNotOpenDestination => 'Could not open the destination folder';
}
