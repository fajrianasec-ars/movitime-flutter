import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkModeNotifier,
      builder: (context, dark, child) {
        return MaterialApp(
          title: 'MoviTime',
          debugShowCheckedModeBanner: false,
          theme: movitimeTheme(),
          home: const SplashPage(),
        );
      },
    );
  }
}