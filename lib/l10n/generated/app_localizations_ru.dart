// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Opengirl';

  @override
  String get navSource => 'Источник';

  @override
  String get navDestination => 'Папка';

  @override
  String get navInstall => 'Установка';

  @override
  String get navSettings => 'Настройки';

  @override
  String get sourceTitle => 'Выберите папку репака';

  @override
  String get sourceSubtitle =>
      'Укажите Opengirl папку с setup.exe и томами fg-*.bin.';

  @override
  String get repackFolderLabel => 'Папка репака';

  @override
  String get repackFolderHint => '/path/to/repack';

  @override
  String get browseForFolder => 'Обзор…';

  @override
  String get scan => 'Сканировать';

  @override
  String get rescan => 'Сканировать снова';

  @override
  String get scanning => 'Сканирование…';

  @override
  String get scanFailed => 'Не удалось проверить эту папку';

  @override
  String get validRepack => 'Репак найден';

  @override
  String get invalidRepack => 'Поддерживаемый репак не найден';

  @override
  String get setupFound => 'Установщик найден';

  @override
  String get setupMissing => 'setup.exe отсутствует';

  @override
  String archivesFound(int count) {
    return 'Томов архива: $count';
  }

  @override
  String checksumsFound(int count) {
    return 'Файлов контрольных сумм: $count';
  }

  @override
  String compressedSize(String size) {
    return 'В архиве: $size';
  }

  @override
  String analysisReady(int files, String size) {
    return 'Файлов: $files, после распаковки около $size';
  }

  @override
  String get engineReady => 'Модуль распаковки готов';

  @override
  String get engineMissing => 'Модуль распаковки недоступен';

  @override
  String wineReady(String version) {
    return 'Wine: $version';
  }

  @override
  String get wineMissing => 'Wine с поддержкой WoW64 не найден';

  @override
  String get wineNotNeeded => 'Распаковка в Windows без Wine';

  @override
  String get pathEncodingWarning =>
      'Используйте обычный ASCII-путь; распаковщик не всегда понимает Unicode';

  @override
  String get selectValidFirst => 'Сначала выберите правильную папку репака';

  @override
  String get destinationTitle => 'Выберите место установки';

  @override
  String get destinationSubtitle =>
      'Выберите папку для распакованной игры. Лучше всего пустую.';

  @override
  String get destinationFolderLabel => 'Папка установки';

  @override
  String get destinationHint => '/path/to/install';

  @override
  String get overwriteExisting => 'Разрешить установку в непустую папку';

  @override
  String freeSpace(String size) {
    return 'Свободно: $size';
  }

  @override
  String get unknownSpace => 'Свободное место неизвестно';

  @override
  String requiredSpace(String size) {
    return 'Нужно около $size';
  }

  @override
  String get destinationInvalid => 'Выберите папку, доступную для записи';

  @override
  String get destinationNotEmpty => 'Папка установки не пуста';

  @override
  String get installTitle => 'Готово к установке';

  @override
  String get installSubtitle =>
      'Opengirl проверяет тома, распаковывает их декодером из репака и проверяет готовые файлы.';

  @override
  String get startInstallation => 'Установить';

  @override
  String get cancelInstallation => 'Отмена';

  @override
  String get restartInstallation => 'Установить снова';

  @override
  String get openDestination => 'Открыть папку';

  @override
  String get statusReady => 'Готово';

  @override
  String get statusPreparing => 'Подготовка';

  @override
  String get statusListing => 'Чтение архивов';

  @override
  String get statusChecking => 'Проверка томов';

  @override
  String get statusExtracting => 'Распаковка';

  @override
  String get statusVerifying => 'Проверка файлов';

  @override
  String get statusComplete => 'Завершено';

  @override
  String get statusFailed => 'Ошибка';

  @override
  String get statusCancelled => 'Отменено';

  @override
  String progressFiles(int done, int total) {
    return '$done из $total файлов';
  }

  @override
  String get progressUnknown => 'Выполняется…';

  @override
  String currentFile(String file) {
    return 'Текущий: $file';
  }

  @override
  String get logTitle => 'Журнал установки';

  @override
  String get noLogs => 'Вывода пока нет';

  @override
  String get copyLogs => 'Копировать журнал';

  @override
  String get copied => 'Скопировано';

  @override
  String get installCompleteTitle => 'Установка завершена';

  @override
  String get installCompleteBody => 'Всё распаковано и прошло проверку.';

  @override
  String get installFailedTitle => 'Установка не удалась';

  @override
  String get installFailedBody =>
      'Проверьте журнал, устраните проблему и попробуйте снова.';

  @override
  String get installCancelledTitle => 'Установка отменена';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get language => 'Язык';

  @override
  String get systemDefault => 'Система';

  @override
  String get traditionalEnglish => 'Traditional English';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get engineSection => 'Распаковка';

  @override
  String bundledEngine(String version) {
    return 'Встроенный fitgirl-extractor $version';
  }

  @override
  String get refreshDiagnostics => 'Обновить диагностику';

  @override
  String get updatesSection => 'Обновления';

  @override
  String get checkForUpdates => 'Проверить обновления';

  @override
  String get checkingForUpdates => 'Проверка обновлений…';

  @override
  String get updateCheckFailed => 'Не удалось проверить обновления';

  @override
  String get upToDate => 'Opengirl обновлён';

  @override
  String updateAvailableBanner(String version) {
    return 'Доступна версия $version';
  }

  @override
  String currentVersion(String version) {
    return 'Текущая версия $version';
  }

  @override
  String get viewRelease => 'Открыть версию';

  @override
  String get viewAllReleases => 'Все версии';

  @override
  String get about => 'О программе';

  @override
  String get aboutBody =>
      'Opengirl устанавливает репаки в стиле FitGirl небольшим быстрым установщиком. Он проверяет тома, использует декодер из самого репака, показывает весь процесс и проверяет готовые файлы.';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get cancel => 'Отмена';

  @override
  String get close => 'Закрыть';

  @override
  String get back => 'Назад';

  @override
  String get ok => 'ОК';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String selectedFolder(String path) {
    return '$path';
  }

  @override
  String missingVolumes(int count) {
    return 'Отсутствует томов: $count';
  }

  @override
  String optionalVolumesMissing(int count) {
    return 'Отсутствует необязательных томов: $count';
  }

  @override
  String get folderNotWritable => 'Папка недоступна для записи';

  @override
  String get engineVersionUnknown => 'неизвестно';

  @override
  String get desktopOnly => 'Только для компьютера';

  @override
  String get fixedSizeWindow =>
      'Окно установщика имеет фиксированный размер 960 × 640';

  @override
  String get extractionEngineCredit =>
      'Распаковку выполняет входящий в Opengirl модуль fitgirl-extractor под лицензией GPL.';

  @override
  String get sourceStepHint =>
      'В правильной папке есть setup.exe и хотя бы один архив fg-*.bin.';

  @override
  String get destinationStepHint =>
      'Игре может понадобиться гораздо больше места, чем занимает загрузка.';

  @override
  String get installStepHint =>
      'Не закрывайте это окно во время проверки и распаковки файлов.';

  @override
  String get clearLogs => 'Очистить';

  @override
  String get volumeList => 'Тома';

  @override
  String get diagnostics => 'Диагностика';

  @override
  String get scanAgainWhenReady => 'Сканируйте снова, когда папка будет готова';

  @override
  String get continueToDestination => 'Перейти к папке';

  @override
  String get continueToInstall => 'Перейти к установке';

  @override
  String get backToSource => 'Назад к источнику';

  @override
  String get backToDestination => 'Назад к папке';

  @override
  String get installationLogEmpty => 'Распаковщик пока ничего не вывел.';

  @override
  String get cancelledByUser => 'Отменено пользователем';

  @override
  String processExited(int code) {
    return 'Процесс завершился с кодом $code';
  }

  @override
  String get couldNotOpenDestination => 'Не удалось открыть папку установки';
}
