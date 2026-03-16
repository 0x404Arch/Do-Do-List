import 'package:do_do_list/providers/theme_provider.dart';
import 'package:do_do_list/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'main_scaffold.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'DoDoList',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.toggleDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,
      home: const MainScaffold(),
    );
  }
}
