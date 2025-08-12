import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
 WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp(
   options: DefaultFirebaseOptions.currentPlatform,
 );
 runApp(MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'College Companion',
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF333232),
        scaffoldBackgroundColor: const Color(0xFFF7B2AD),
        iconTheme: const IconThemeData(color: Color(0xFFB7B7B7)),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.black,
        scaffoldBackgroundColor: const Color(0xFF121212),
        iconTheme: const IconThemeData(color: Color(0xFFB7B7B7)),
      ),
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      home: DashboardPage(
        userName: "John Doe",
        onThemeChanged: _toggleTheme,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}
