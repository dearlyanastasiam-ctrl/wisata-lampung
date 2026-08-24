import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://buknxljfibpvxdqrpquc.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ1a254bGpmaWJwdnhkcXJwcXVjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzkwMTYxMzIsImV4cCI6MjA5NDU5MjEzMn0.9jwAlgo_SThnBr4h6La67Oy-EaGtBV23jGFk0UU7E7k',
  );

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class AppTheme {
  static const Color background   = Color(0xFFF7FAFB);
  static const Color surface      = Color(0xFFFFFFFF);
  static const Color surfaceAlt   = Color(0xFFEDF6F4);
  static const Color primary      = Color(0xFF3A86A8);
  static const Color primaryLight = Color(0xFF5BA3C2);
  static const Color primarySoft  = Color(0xFFE1F2F8);
  static const Color rose         = Color(0xFF52A78A);
  static const Color roseLight    = Color(0xFFD4EDE7);
  static const Color roseGold     = Color(0xFF5BA3C2);
  static const Color gold         = Color(0xFFD4943A);
  static const Color goldLight    = Color(0xFFFFF3DC);
  static const Color textDark     = Color(0xFF1A2E3A);
  static const Color textMid      = Color(0xFF3D6070);
  static const Color textMuted    = Color(0xFF8AAAB8);
  static const Color textLight    = Color(0xFFF0F8FB);
  static const Color cardBorder   = Color(0xFFD4E8F0);
  static const Color darkBg       = Color(0xFF0E0B16);
  static const Color cardDark     = Color(0xFFFFFFFF);
  static const Color cardMid      = Color(0xFFEDF6F4);
  static const Color dustyRose    = Color(0xFF52A78A);
  static const Color mauve        = Color(0xFF3A86A8);
  static const Color lavender     = Color(0xFF5BA3C2);
  static const Color blush        = Color(0xFFD4EDE7);
  static const Color softGold     = Color(0xFFFFF3DC);
  static const Color gradStart    = Color(0xFFE1F2F8);
  static const Color lightTeal    = Color(0xFF52A78A);
  static const Color textSoft     = Color(0xFF3D6070);
}

ThemeData get _appTheme => ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: AppTheme.primary,
        secondary: AppTheme.rose,
        surface: AppTheme.surface,
      ),
      scaffoldBackgroundColor: AppTheme.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: AppTheme.textDark),
        titleTextStyle: TextStyle(
          color: AppTheme.textDark,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _appTheme,
      home: const SplashScreen(),
    );
  }
}