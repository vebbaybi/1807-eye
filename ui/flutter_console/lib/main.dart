import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'core/env.dart';
import 'ui/pages/console_page.dart';

void main() {
  runApp(const EyeConsoleApp());
}

class EyeConsoleApp extends StatelessWidget {
  const EyeConsoleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Env.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const ConsolePage(),
    );
  }
}
