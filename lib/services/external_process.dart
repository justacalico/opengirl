import 'dart:io';

abstract class ExternalProcess {
  Stream<List<int>> get stdout;
  Stream<List<int>> get stderr;
  Future<int> get exitCode;
  bool kill();
}

// coverage:ignore-start
class IoExternalProcess implements ExternalProcess {
  const IoExternalProcess(this.process);

  final Process process;

  @override
  Stream<List<int>> get stdout => process.stdout;
  @override
  Stream<List<int>> get stderr => process.stderr;
  @override
  Future<int> get exitCode => process.exitCode;
  @override
  bool kill() => process.kill();
}

// coverage:ignore-end

typedef ExternalProcessFactory = Future<ExternalProcess> Function(
  String executable,
  List<String> arguments, {
  Map<String, String>? environment,
});

// coverage:ignore-start
Future<ExternalProcess> defaultExternalProcessFactory(
  String executable,
  List<String> arguments, {
  Map<String, String>? environment,
}) async => IoExternalProcess(
  await Process.start(executable, arguments, environment: environment),
);
// coverage:ignore-end
