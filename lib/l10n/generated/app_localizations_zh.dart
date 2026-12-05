// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Opengirl';

  @override
  String get navSource => '来源';

  @override
  String get navDestination => '目标位置';

  @override
  String get navInstall => '安装';

  @override
  String get navSettings => '设置';

  @override
  String get sourceTitle => '选择重新打包文件夹';

  @override
  String get sourceSubtitle => '将 Opengirl 指向包含 setup.exe 和 fg-*.bin 分卷的文件夹。';

  @override
  String get repackFolderLabel => '重新打包文件夹';

  @override
  String get repackFolderHint => '/path/to/repack';

  @override
  String get browseForFolder => '浏览…';

  @override
  String get scan => '扫描';

  @override
  String get rescan => '重新扫描';

  @override
  String get scanning => '正在扫描…';

  @override
  String get scanFailed => '无法扫描此文件夹';

  @override
  String get validRepack => '已检测到重新打包';

  @override
  String get invalidRepack => '未找到受支持的重新打包';

  @override
  String get setupFound => '已找到安装程序';

  @override
  String get setupMissing => '缺少 setup.exe';

  @override
  String archivesFound(int count) {
    return '$count 个归档分卷';
  }

  @override
  String checksumsFound(int count) {
    return '$count 个校验文件';
  }

  @override
  String compressedSize(String size) {
    return '压缩后 $size';
  }

  @override
  String analysisReady(int files, String size) {
    return '$files 个文件，解压后约 $size';
  }

  @override
  String get engineReady => '解包引擎已就绪';

  @override
  String get engineMissing => '解包引擎不可用';

  @override
  String wineReady(String version) {
    return 'Wine：$version';
  }

  @override
  String get wineMissing => '未找到支持 WoW64 的 Wine';

  @override
  String get wineNotNeeded => 'Windows 原生解包';

  @override
  String get pathEncodingWarning => '请使用纯 ASCII 路径；解包器无法处理部分 Unicode 路径';

  @override
  String get selectValidFirst => '请先选择有效的重新打包文件夹';

  @override
  String get destinationTitle => '选择安装位置';

  @override
  String get destinationSubtitle => '选择接收解压后游戏的文件夹。最好使用空文件夹。';

  @override
  String get destinationFolderLabel => '安装文件夹';

  @override
  String get destinationHint => '/path/to/install';

  @override
  String get overwriteExisting => '允许安装到非空文件夹';

  @override
  String freeSpace(String size) {
    return '剩余 $size';
  }

  @override
  String get unknownSpace => '可用空间未知';

  @override
  String requiredSpace(String size) {
    return '约需 $size';
  }

  @override
  String get destinationInvalid => '请选择可写的安装文件夹';

  @override
  String get destinationNotEmpty => '目标文件夹不是空的';

  @override
  String get installTitle => '准备安装';

  @override
  String get installSubtitle => 'Opengirl 会校验分卷，使用重新打包自带的解码器解包，并检查完成的文件。';

  @override
  String get startInstallation => '安装';

  @override
  String get cancelInstallation => '取消';

  @override
  String get restartInstallation => '重新安装';

  @override
  String get openDestination => '打开文件夹';

  @override
  String get statusReady => '就绪';

  @override
  String get statusPreparing => '正在准备';

  @override
  String get statusListing => '正在读取归档';

  @override
  String get statusChecking => '正在校验分卷';

  @override
  String get statusExtracting => '正在解包';

  @override
  String get statusVerifying => '正在校验文件';

  @override
  String get statusComplete => '完成';

  @override
  String get statusFailed => '失败';

  @override
  String get statusCancelled => '已取消';

  @override
  String progressFiles(int done, int total) {
    return '$total 个文件中的 $done 个';
  }

  @override
  String get progressUnknown => '正在处理…';

  @override
  String currentFile(String file) {
    return '当前：$file';
  }

  @override
  String get logTitle => '安装日志';

  @override
  String get noLogs => '还没有输出';

  @override
  String get copyLogs => '复制日志';

  @override
  String get copied => '已复制';

  @override
  String get installCompleteTitle => '安装完成';

  @override
  String get installCompleteBody => '所有内容都已解包并通过校验。';

  @override
  String get installFailedTitle => '安装失败';

  @override
  String get installFailedBody => '请查看日志，解决问题后重试。';

  @override
  String get installCancelledTitle => '安装已取消';

  @override
  String get settingsTitle => '设置';

  @override
  String get language => '语言';

  @override
  String get systemDefault => '系统';

  @override
  String get traditionalEnglish => 'Traditional English';

  @override
  String get appearance => '外观';

  @override
  String get themeSystem => '系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get engineSection => '解包';

  @override
  String bundledEngine(String version) {
    return '内置 fitgirl-extractor $version';
  }

  @override
  String get refreshDiagnostics => '刷新诊断';

  @override
  String get updatesSection => '更新';

  @override
  String get checkForUpdates => '检查更新';

  @override
  String get checkingForUpdates => '正在检查更新…';

  @override
  String get updateCheckFailed => '无法检查更新';

  @override
  String get upToDate => 'Opengirl 已是最新';

  @override
  String updateAvailableBanner(String version) {
    return '版本 $version 已可用';
  }

  @override
  String currentVersion(String version) {
    return '当前版本 $version';
  }

  @override
  String get viewRelease => '查看此版本';

  @override
  String get viewAllReleases => '全部版本';

  @override
  String get about => '关于';

  @override
  String get aboutBody =>
      'Opengirl 用小巧快速的安装器安装 FitGirl 风格重新打包。它会校验归档分卷，调用每个重新打包内置的解码器，清楚显示过程，并检查最终文件。';

  @override
  String get confirm => '确认';

  @override
  String get cancel => '取消';

  @override
  String get close => '关闭';

  @override
  String get back => '返回';

  @override
  String get ok => '确定';

  @override
  String get continueLabel => '继续';

  @override
  String selectedFolder(String path) {
    return '$path';
  }

  @override
  String missingVolumes(int count) {
    return '缺少 $count 个列出的分卷';
  }

  @override
  String optionalVolumesMissing(int count) {
    return '缺少 $count 个可选分卷';
  }

  @override
  String get folderNotWritable => '文件夹不可写';

  @override
  String get engineVersionUnknown => '未知';

  @override
  String get desktopOnly => '仅限桌面平台';

  @override
  String get fixedSizeWindow => '安装器窗口固定为 960 × 640';

  @override
  String get extractionEngineCredit =>
      '解包由 Opengirl 内置的 GPL 许可 fitgirl-extractor 引擎执行。';

  @override
  String get sourceStepHint => '有效文件夹应包含 setup.exe 和至少一个 fg-*.bin 归档。';

  @override
  String get destinationStepHint => '游戏所需空间可能远大于压缩包体积。';

  @override
  String get installStepHint => '校验和解包文件时请保持此窗口打开。';

  @override
  String get clearLogs => '清除';

  @override
  String get volumeList => '分卷';

  @override
  String get diagnostics => '诊断';

  @override
  String get scanAgainWhenReady => '文件夹准备好后重新扫描';

  @override
  String get continueToDestination => '继续到目标位置';

  @override
  String get continueToInstall => '继续到安装';

  @override
  String get backToSource => '返回来源';

  @override
  String get backToDestination => '返回目标位置';

  @override
  String get installationLogEmpty => '解包器还没有写入任何内容。';

  @override
  String get cancelledByUser => '已被用户取消';

  @override
  String processExited(int code) {
    return '进程退出，代码为 $code';
  }

  @override
  String get couldNotOpenDestination => '无法打开目标文件夹';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => 'Opengirl';

  @override
  String get navSource => '来源';

  @override
  String get navDestination => '目标位置';

  @override
  String get navInstall => '安装';

  @override
  String get navSettings => '设置';

  @override
  String get sourceTitle => '选择重新打包文件夹';

  @override
  String get sourceSubtitle => '将 Opengirl 指向包含 setup.exe 和 fg-*.bin 分卷的文件夹。';

  @override
  String get repackFolderLabel => '重新打包文件夹';

  @override
  String get repackFolderHint => '/path/to/repack';

  @override
  String get browseForFolder => '浏览…';

  @override
  String get scan => '扫描';

  @override
  String get rescan => '重新扫描';

  @override
  String get scanning => '正在扫描…';

  @override
  String get scanFailed => '无法扫描此文件夹';

  @override
  String get validRepack => '已检测到重新打包';

  @override
  String get invalidRepack => '未找到受支持的重新打包';

  @override
  String get setupFound => '已找到安装程序';

  @override
  String get setupMissing => '缺少 setup.exe';

  @override
  String archivesFound(int count) {
    return '$count 个归档分卷';
  }

  @override
  String checksumsFound(int count) {
    return '$count 个校验文件';
  }

  @override
  String compressedSize(String size) {
    return '压缩后 $size';
  }

  @override
  String analysisReady(int files, String size) {
    return '$files 个文件，解压后约 $size';
  }

  @override
  String get engineReady => '解包引擎已就绪';

  @override
  String get engineMissing => '解包引擎不可用';

  @override
  String wineReady(String version) {
    return 'Wine：$version';
  }

  @override
  String get wineMissing => '未找到支持 WoW64 的 Wine';

  @override
  String get wineNotNeeded => 'Windows 原生解包';

  @override
  String get pathEncodingWarning => '请使用纯 ASCII 路径；解包器无法处理部分 Unicode 路径';

  @override
  String get selectValidFirst => '请先选择有效的重新打包文件夹';

  @override
  String get destinationTitle => '选择安装位置';

  @override
  String get destinationSubtitle => '选择接收解压后游戏的文件夹。最好使用空文件夹。';

  @override
  String get destinationFolderLabel => '安装文件夹';

  @override
  String get destinationHint => '/path/to/install';

  @override
  String get overwriteExisting => '允许安装到非空文件夹';

  @override
  String freeSpace(String size) {
    return '剩余 $size';
  }

  @override
  String get unknownSpace => '可用空间未知';

  @override
  String requiredSpace(String size) {
    return '约需 $size';
  }

  @override
  String get destinationInvalid => '请选择可写的安装文件夹';

  @override
  String get destinationNotEmpty => '目标文件夹不是空的';

  @override
  String get installTitle => '准备安装';

  @override
  String get installSubtitle => 'Opengirl 会校验分卷，使用重新打包自带的解码器解包，并检查完成的文件。';

  @override
  String get startInstallation => '安装';

  @override
  String get cancelInstallation => '取消';

  @override
  String get restartInstallation => '重新安装';

  @override
  String get openDestination => '打开文件夹';

  @override
  String get statusReady => '就绪';

  @override
  String get statusPreparing => '正在准备';

  @override
  String get statusListing => '正在读取归档';

  @override
  String get statusChecking => '正在校验分卷';

  @override
  String get statusExtracting => '正在解包';

  @override
  String get statusVerifying => '正在校验文件';

  @override
  String get statusComplete => '完成';

  @override
  String get statusFailed => '失败';

  @override
  String get statusCancelled => '已取消';

  @override
  String progressFiles(int done, int total) {
    return '$total 个文件中的 $done 个';
  }

  @override
  String get progressUnknown => '正在处理…';

  @override
  String currentFile(String file) {
    return '当前：$file';
  }

  @override
  String get logTitle => '安装日志';

  @override
  String get noLogs => '还没有输出';

  @override
  String get copyLogs => '复制日志';

  @override
  String get copied => '已复制';

  @override
  String get installCompleteTitle => '安装完成';

  @override
  String get installCompleteBody => '所有内容都已解包并通过校验。';

  @override
  String get installFailedTitle => '安装失败';

  @override
  String get installFailedBody => '请查看日志，解决问题后重试。';

  @override
  String get installCancelledTitle => '安装已取消';

  @override
  String get settingsTitle => '设置';

  @override
  String get language => '语言';

  @override
  String get systemDefault => '系统';

  @override
  String get traditionalEnglish => 'Traditional English';

  @override
  String get appearance => '外观';

  @override
  String get themeSystem => '系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get engineSection => '解包';

  @override
  String bundledEngine(String version) {
    return '内置 fitgirl-extractor $version';
  }

  @override
  String get refreshDiagnostics => '刷新诊断';

  @override
  String get updatesSection => '更新';

  @override
  String get checkForUpdates => '检查更新';

  @override
  String get checkingForUpdates => '正在检查更新…';

  @override
  String get updateCheckFailed => '无法检查更新';

  @override
  String get upToDate => 'Opengirl 已是最新';

  @override
  String updateAvailableBanner(String version) {
    return '版本 $version 已可用';
  }

  @override
  String currentVersion(String version) {
    return '当前版本 $version';
  }

  @override
  String get viewRelease => '查看此版本';

  @override
  String get viewAllReleases => '全部版本';

  @override
  String get about => '关于';

  @override
  String get aboutBody =>
      'Opengirl 用小巧快速的安装器安装 FitGirl 风格重新打包。它会校验归档分卷，调用每个重新打包内置的解码器，清楚显示过程，并检查最终文件。';

  @override
  String get confirm => '确认';

  @override
  String get cancel => '取消';

  @override
  String get close => '关闭';

  @override
  String get back => '返回';

  @override
  String get ok => '确定';

  @override
  String get continueLabel => '继续';

  @override
  String selectedFolder(String path) {
    return '$path';
  }

  @override
  String missingVolumes(int count) {
    return '缺少 $count 个列出的分卷';
  }

  @override
  String optionalVolumesMissing(int count) {
    return '缺少 $count 个可选分卷';
  }

  @override
  String get folderNotWritable => '文件夹不可写';

  @override
  String get engineVersionUnknown => '未知';

  @override
  String get desktopOnly => '仅限桌面平台';

  @override
  String get fixedSizeWindow => '安装器窗口固定为 960 × 640';

  @override
  String get extractionEngineCredit =>
      '解包由 Opengirl 内置的 GPL 许可 fitgirl-extractor 引擎执行。';

  @override
  String get sourceStepHint => '有效文件夹应包含 setup.exe 和至少一个 fg-*.bin 归档。';

  @override
  String get destinationStepHint => '游戏所需空间可能远大于压缩包体积。';

  @override
  String get installStepHint => '校验和解包文件时请保持此窗口打开。';

  @override
  String get clearLogs => '清除';

  @override
  String get volumeList => '分卷';

  @override
  String get diagnostics => '诊断';

  @override
  String get scanAgainWhenReady => '文件夹准备好后重新扫描';

  @override
  String get continueToDestination => '继续到目标位置';

  @override
  String get continueToInstall => '继续到安装';

  @override
  String get backToSource => '返回来源';

  @override
  String get backToDestination => '返回目标位置';

  @override
  String get installationLogEmpty => '解包器还没有写入任何内容。';

  @override
  String get cancelledByUser => '已被用户取消';

  @override
  String processExited(int code) {
    return '进程退出，代码为 $code';
  }

  @override
  String get couldNotOpenDestination => '无法打开目标文件夹';
}
