// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LandingLocalizationsEn extends LandingLocalizations {
  LandingLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tagline =>
      'Install FitGirl-style repacks with clear verification, logs and progress.';

  @override
  String get download => 'Download';

  @override
  String get openApp => 'About the app';

  @override
  String get features => 'Why Opengirl';

  @override
  String get featureBrowse => 'Reads the repack';

  @override
  String get featureBrowseText =>
      'Finds setup.exe, every archive volume and the checksum manifest in the folder you choose.';

  @override
  String get featureInstall => 'Verified extraction';

  @override
  String get featureInstallText =>
      'Archive volumes are checked before extraction and finished files can be verified again.';

  @override
  String get featureSubs => 'Real progress';

  @override
  String get featureSubsText =>
      'The installer shows the file currently being unpacked instead of pretending with fake percentages.';

  @override
  String get featureSync => 'Desktop focused';

  @override
  String get featureSyncText =>
      'Windows, Linux and macOS builds use a fixed installer window with no mobile clutter.';

  @override
  String get screenshots => 'Screenshots';

  @override
  String get appSectionTitle => 'The app';

  @override
  String get appSectionText =>
      'Opengirl is a desktop app for Windows, Linux and macOS.';

  @override
  String get downloads => 'Downloads';

  @override
  String get downloadsHint =>
      'Grab the latest release for your platform straight from GitLab.';

  @override
  String get downloadsEmpty => 'No releases yet, check back soon.';

  @override
  String get viewOnGitLab => 'View releases on GitLab';

  @override
  String get flatpakInstall => 'Install the Flatpak';

  @override
  String get loadReleasesFailed => 'Could not load releases';

  @override
  String get retry => 'Retry';

  @override
  String get releasedOn => 'Released';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeOled => 'OLED';

  @override
  String get languageSystem => 'System';

  @override
  String get sourceCode => 'Source code';
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class LandingLocalizationsEnGb extends LandingLocalizationsEn {
  LandingLocalizationsEnGb() : super('en_GB');

  @override
  String get tagline =>
      'Install FitGirl-style repacks with clear verification, logs and progress.';

  @override
  String get download => 'Download';

  @override
  String get openApp => 'About the app';

  @override
  String get features => 'Why Opengirl';

  @override
  String get featureBrowse => 'Reads the repack';

  @override
  String get featureBrowseText =>
      'Finds setup.exe, every archive volume and the checksum manifest in the folder you choose.';

  @override
  String get featureInstall => 'Verified extraction';

  @override
  String get featureInstallText =>
      'Archive volumes are checked before extraction and finished files can be verified again.';

  @override
  String get featureSubs => 'Real progress';

  @override
  String get featureSubsText =>
      'The installer shows the file currently being unpacked instead of pretending with fake percentages.';

  @override
  String get featureSync => 'Desktop focused';

  @override
  String get featureSyncText =>
      'Windows, Linux and macOS builds use a fixed installer window with no mobile clutter.';

  @override
  String get screenshots => 'Screenshots';

  @override
  String get appSectionTitle => 'The app';

  @override
  String get appSectionText =>
      'Opengirl is a desktop app for Windows, Linux and macOS.';

  @override
  String get downloads => 'Downloads';

  @override
  String get downloadsHint =>
      'Grab the latest release for your platform straight from GitLab.';

  @override
  String get downloadsEmpty => 'No releases yet, check back soon.';

  @override
  String get viewOnGitLab => 'View releases on GitLab';

  @override
  String get flatpakInstall => 'Install the Flatpak';

  @override
  String get loadReleasesFailed => 'Could not load releases';

  @override
  String get retry => 'Retry';

  @override
  String get releasedOn => 'Released';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeOled => 'OLED';

  @override
  String get languageSystem => 'System';

  @override
  String get sourceCode => 'Source code';
}
