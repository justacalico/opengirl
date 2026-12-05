// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Irish (`ga`).
class AppLocalizationsGa extends AppLocalizations {
  AppLocalizationsGa([String locale = 'ga']) : super(locale);

  @override
  String get appTitle => 'Opengirl';

  @override
  String get navSource => 'Foinse';

  @override
  String get navDestination => 'Ceann scríbe';

  @override
  String get navInstall => 'Suiteáil';

  @override
  String get navSettings => 'Socruithe';

  @override
  String get sourceTitle => 'Roghnaigh fillteán an athphacála';

  @override
  String get sourceSubtitle =>
      'Treoraigh Opengirl chuig an bhfillteán ina bhfuil setup.exe agus na himlár fg-*.bin.';

  @override
  String get repackFolderLabel => 'Fillteán an athphacála';

  @override
  String get repackFolderHint => '/path/to/repack';

  @override
  String get browseForFolder => 'Brabhsáil…';

  @override
  String get scan => 'Scan';

  @override
  String get rescan => 'Scan arís';

  @override
  String get scanning => 'Á scanadh…';

  @override
  String get scanFailed => 'Níorbh fhéidir an fillteán seo a scanadh';

  @override
  String get validRepack => 'Athphacáil aimsithe';

  @override
  String get invalidRepack => 'Níor aimsíodh athphacáil dtacaithe';

  @override
  String get setupFound => 'Suiteálaí aimsithe';

  @override
  String get setupMissing => 'Tá setup.exe in easnamh';

  @override
  String archivesFound(int count) {
    return '$count imlár cartlainne';
  }

  @override
  String checksumsFound(int count) {
    return '$count comhad seicéala';
  }

  @override
  String compressedSize(String size) {
    return '$size pacáilte';
  }

  @override
  String analysisReady(int files, String size) {
    return '$files comhad, thart ar $size díphacáilte';
  }

  @override
  String get engineReady => 'Inneall eastósctha réidh';

  @override
  String get engineMissing => 'Níl an t-inneall eastósctha ar fáil';

  @override
  String wineReady(String version) {
    return 'Wine: $version';
  }

  @override
  String get wineMissing => 'Níor aimsíodh Wine le tacaíocht WoW64';

  @override
  String get wineNotNeeded => 'Eastóscadh dúchais Windows';

  @override
  String get pathEncodingWarning =>
      'Bain úsáid as cosán ASCII simplí; níl an t-eastósccóir in ann roinnt cosán Unicode a láimhseáil';

  @override
  String get selectValidFirst => 'Roghnaigh fillteán athphacála bailí ar dtús';

  @override
  String get destinationTitle => 'Roghnaigh áit na suiteála';

  @override
  String get destinationSubtitle =>
      'Roghnaigh an fillteán a gheobhaidh an cluiche díphacáilte. Is fearr fillteán folamh.';

  @override
  String get destinationFolderLabel => 'Fillteán suiteála';

  @override
  String get destinationHint => '/path/to/install';

  @override
  String get overwriteExisting =>
      'Ceadaigh suiteáil isteach i bhfillteán neamhfholamh';

  @override
  String freeSpace(String size) {
    return '$size saor';
  }

  @override
  String get unknownSpace => 'Spás saor anaithnid';

  @override
  String requiredSpace(String size) {
    return 'Teastaíonn thart ar $size';
  }

  @override
  String get destinationInvalid => 'Roghnaigh fillteán suiteála inscríofa';

  @override
  String get destinationNotEmpty => 'Níl an ceann scríbe folamh';

  @override
  String get installTitle => 'Réidh le suiteáil';

  @override
  String get installSubtitle =>
      'Fíoraíonn Opengirl na himláir, díphacálann sé iad le díchódóir an athphacála agus seiceálann sé na comhaid chríochnaithe.';

  @override
  String get startInstallation => 'Suiteáil';

  @override
  String get cancelInstallation => 'Cealaigh';

  @override
  String get restartInstallation => 'Suiteáil arís';

  @override
  String get openDestination => 'Oscail an fillteán';

  @override
  String get statusReady => 'Réidh';

  @override
  String get statusPreparing => 'Á ullmhú';

  @override
  String get statusListing => 'Cartlanna á léamh';

  @override
  String get statusChecking => 'Imláir á bhfíorú';

  @override
  String get statusExtracting => 'Á eastóscadh';

  @override
  String get statusVerifying => 'Comhaid á bhfíorú';

  @override
  String get statusComplete => 'Críochnaithe';

  @override
  String get statusFailed => 'Theip';

  @override
  String get statusCancelled => 'Cealaithe';

  @override
  String progressFiles(int done, int total) {
    return '$done as $total comhad';
  }

  @override
  String get progressUnknown => 'Ag obair…';

  @override
  String currentFile(String file) {
    return 'Reatha: $file';
  }

  @override
  String get logTitle => 'Loga na suiteála';

  @override
  String get noLogs => 'Níl aon aschur fós';

  @override
  String get copyLogs => 'Cóipeáil an loga';

  @override
  String get copied => 'Cóipeáilte';

  @override
  String get installCompleteTitle => 'Suiteáil chríochnaithe';

  @override
  String get installCompleteBody =>
      'Díphacáiladh gach rud agus rith sé an fíorú.';

  @override
  String get installFailedTitle => 'Theip ar an suiteáil';

  @override
  String get installFailedBody =>
      'Déan athbhreithniú ar an loga, ceartaigh an fhadhb agus bain triail as arís.';

  @override
  String get installCancelledTitle => 'Suiteáil cealaithe';

  @override
  String get settingsTitle => 'Socruithe';

  @override
  String get language => 'Teanga';

  @override
  String get systemDefault => 'Córas';

  @override
  String get traditionalEnglish => 'Traditional English';

  @override
  String get appearance => 'Cuma';

  @override
  String get themeSystem => 'Córas';

  @override
  String get themeLight => 'Solas';

  @override
  String get themeDark => 'Dorcha';

  @override
  String get engineSection => 'Eastóscadh';

  @override
  String bundledEngine(String version) {
    return 'fitgirl-extractor $version inléite';
  }

  @override
  String get refreshDiagnostics => 'Athnuachan dhiagnois';

  @override
  String get updatesSection => 'Nuashonruithe';

  @override
  String get checkForUpdates => 'Seiceáil le haghaidh nuashonruithe';

  @override
  String get checkingForUpdates => 'Nuashonruithe á seiceáil…';

  @override
  String get updateCheckFailed => 'Níorbh fhéidir nuashonruithe a sheiceáil';

  @override
  String get upToDate => 'Tá Opengirl cothrom le dáta';

  @override
  String updateAvailableBanner(String version) {
    return 'Tá leagan $version ar fáil';
  }

  @override
  String currentVersion(String version) {
    return 'Leagan reatha $version';
  }

  @override
  String get viewRelease => 'Féach ar an eisiúint';

  @override
  String get viewAllReleases => 'Gach eisiúint';

  @override
  String get about => 'Maidir leis';

  @override
  String get aboutBody =>
      'Suiteálann Opengirl athphacálacha ar nós FitGirl le suiteálaí beag tapa. Fíoraíonn sé imláir na cartlainne, úsáideann sé an díchódóir atá laistigh den athphacáil, taispeánann sé gach céim agus seiceálann sé na comhaid chríochnaithe.';

  @override
  String get confirm => 'Deimhnigh';

  @override
  String get cancel => 'Cealaigh';

  @override
  String get close => 'Dún';

  @override
  String get back => 'Siar';

  @override
  String get ok => 'Ceart go leor';

  @override
  String get continueLabel => 'Lean ar aghaidh';

  @override
  String selectedFolder(String path) {
    return '$path';
  }

  @override
  String missingVolumes(int count) {
    return 'Tá $count imlár liostaithe in easnamh';
  }

  @override
  String optionalVolumesMissing(int count) {
    return 'Tá $count imlár roghnach in easnamh';
  }

  @override
  String get folderNotWritable => 'Níl an fillteán inscríofa';

  @override
  String get engineVersionUnknown => 'anaithnid';

  @override
  String get desktopOnly => 'Don deisce amháin';

  @override
  String get fixedSizeWindow =>
      'Tá fuinneog an tsuiteálaí socraithe ag 960 × 640';

  @override
  String get extractionEngineCredit =>
      'Déanann an t-inneall fitgirl-extractor atá in Opengirl, faoi cheadúnas GPL, an eastóscadh.';

  @override
  String get sourceStepHint =>
      'Tá setup.exe agus cartlann fg-*.bin amháin ar a laghad i bhfillteán bailí.';

  @override
  String get destinationStepHint =>
      'Féadfaidh níos mó spáis a bheith ag teastáil ón gcluiche ná ón íoslódáil phacáilte.';

  @override
  String get installStepHint =>
      'Coinnigh an fhuinneog seo ar oscailt le linn fíorú agus eastósctha na gcomhad.';

  @override
  String get clearLogs => 'Glan';

  @override
  String get volumeList => 'Imláir';

  @override
  String get diagnostics => 'Diagnois';

  @override
  String get scanAgainWhenReady => 'Scan arís nuair a bheidh an fillteán réidh';

  @override
  String get continueToDestination => 'Lean chuig an gceann scríbe';

  @override
  String get continueToInstall => 'Lean chuig an suiteáil';

  @override
  String get backToSource => 'Siar chuig an bhfoinse';

  @override
  String get backToDestination => 'Siar chuig an gceann scríbe';

  @override
  String get installationLogEmpty =>
      'Níl aon rud scríofa ag an eastósccóir fós.';

  @override
  String get cancelledByUser => 'Cealaithe ag an úsáideoir';

  @override
  String processExited(int code) {
    return 'Scoir an próiseas le cód $code';
  }

  @override
  String get couldNotOpenDestination =>
      'Níorbh fhéidir fillteán an cheanna scríbe a oscailt';
}
