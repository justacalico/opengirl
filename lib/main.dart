import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'opengirl_app.dart';
import 'services/window_controller.dart';

// coverage:ignore-start
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb && (Platform.isLinux || Platform.isWindows || Platform.isMacOS)) {
    await initDesktopWindow();
  }
  runApp(await OpengirlApp.bootstrap());
}
// coverage:ignore-end
