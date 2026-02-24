import 'package:flutter/material.dart';
import 'screens/feed_screen.dart';

void main() {
  runApp(AnimeFacebookApp());
}

class AnimeFacebookApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AnimeBook',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF47521),
          primary: const Color(0xFFF47521),
          surface: const Color(0xFF23252B),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF141519),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF141519),
          elevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: Color(0xFFF47521)),
          titleTextStyle: TextStyle(
            color: Color(0xFFF47521),
            fontSize: 26,
            fontWeight: FontWeight.bold,
            letterSpacing: -1.2,
          ),
        ),
      ),
      home: FeedScreen(),
    );
  }
}