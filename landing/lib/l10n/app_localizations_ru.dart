// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class LandingLocalizationsRu extends LandingLocalizations {
  LandingLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get tagline =>
      'Устанавливайте репаки в стиле FitGirl с понятной проверкой, журналом и прогрессом.';

  @override
  String get download => 'Скачать';

  @override
  String get openApp => 'О приложении';

  @override
  String get features => 'Почему Opengirl';

  @override
  String get featureBrowse => 'Читает репак';

  @override
  String get featureBrowseText =>
      'Находит setup.exe, все тома архива и список контрольных сумм в выбранной папке.';

  @override
  String get featureInstall => 'Проверенная распаковка';

  @override
  String get featureInstallText =>
      'Тома проверяются до распаковки, а готовые файлы можно проверить снова.';

  @override
  String get featureSubs => 'Настоящий прогресс';

  @override
  String get featureSubsText =>
      'Установщик показывает распаковываемый файл вместо выдуманных процентов.';

  @override
  String get featureSync => 'Сделано для компьютера';

  @override
  String get featureSyncText =>
      'В Windows, Linux и macOS используется фиксированное окно установщика.';

  @override
  String get screenshots => 'Скриншоты';

  @override
  String get appSectionTitle => 'Приложение';

  @override
  String get appSectionText =>
      'Opengirl это приложение для Windows, Linux и macOS.';

  @override
  String get downloads => 'Загрузки';

  @override
  String get downloadsHint =>
      'Возьмите последний релиз для вашей платформы прямо с GitLab.';

  @override
  String get downloadsEmpty => 'Релизов пока нет, загляните позже.';

  @override
  String get viewOnGitLab => 'Релизы на GitLab';

  @override
  String get flatpakInstall => 'Установить Flatpak';

  @override
  String get loadReleasesFailed => 'Не удалось загрузить релизы';

  @override
  String get retry => 'Повторить';

  @override
  String get releasedOn => 'Выпущено';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeOled => 'OLED';

  @override
  String get languageSystem => 'Системный';

  @override
  String get sourceCode => 'Исходный код';
}
