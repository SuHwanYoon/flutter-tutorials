// ==========================================
// 🚀 앱 진입점
// ==========================================
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_tutorial/data/notifiers.dart';
import 'package:flutter_tutorial/views/pages/welcome_page.dart';

void main() {
  runApp(const MyApp());
}

// 💡 1. 마우스 드래그를 터치처럼 인식시키는 커스텀 Behavior
class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse, // 👈 마우스 드래그 허용!
    PointerDeviceKind.trackpad,
  };
}
//Material App(Stateful)
//Scaffold
//App title
//Bottom navigation bera setState

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

// _MyAppState
class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkMode, child) {
        return MaterialApp(
          // 💡 2. 전역 스크롤 비헤이비어 등록
          scrollBehavior: AppScrollBehavior(),
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: isDarkMode ? Brightness.dark : Brightness.light,
            ),
          ), // TeameDate
          home: WelcomePage(), // Scalffold
        ); // MaterialApp
      },
    );
  }
}
