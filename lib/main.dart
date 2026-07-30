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
      // Kalau web → cek production atau localhost
      home: kIsWeb ? const WebPhoneWrapper() : const SplashScreen(),
    );
  }
}

class WebPhoneWrapper extends StatelessWidget {
  const WebPhoneWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Cek apakah dibuka dari Netlify atau localhost
    final host = Uri.base.host;
    final isProduction = !host.contains('localhost') &&
        !host.contains('127.0.0.1');

    // Kalau localhost (flutter run) → tampil normal seperti desktop
    if (!isProduction) {
      return const SplashScreen();
    }

    // Kalau Netlify → pakai frame iPhone
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenH = constraints.maxHeight;
            final screenW = constraints.maxWidth;

            double phoneW = screenW * 0.82;
            double phoneH = phoneW * (844 / 390);

            if (phoneH > screenH * 0.92) {
              phoneH = screenH * 0.92;
              phoneW = phoneH * (390 / 844);
            }

            final borderRadius = phoneW * 0.08;
            final sideButtonW = phoneW * 0.022;
            final sideButtonH = phoneH * 0.06;

            return Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Tombol Volume Kiri
                  Positioned(
                    left: constraints.maxWidth / 2 - phoneW / 2 - sideButtonW,
                    top: constraints.maxHeight / 2 - phoneH * 0.18,
                    child: Column(children: [
                      _sideButton(sideButtonW, sideButtonH * 0.6),
                      SizedBox(height: phoneH * 0.02),
                      _sideButton(sideButtonW, sideButtonH),
                      SizedBox(height: phoneH * 0.015),
                      _sideButton(sideButtonW, sideButtonH),
                    ]),
                  ),
                  // Tombol Power Kanan
                  Positioned(
                    right: constraints.maxWidth / 2 - phoneW / 2 - sideButtonW,
                    top: constraints.maxHeight / 2 - phoneH * 0.08,
                    child: _sideButton(sideButtonW, sideButtonH * 1.2),
                  ),
                  // Body HP
                  Container(
                    width: phoneW,
                    height: phoneH,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(borderRadius),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2a2a2a), Color(0xFF1a1a1a)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.8),
                          blurRadius: 40,
                          offset: const Offset(0, 20),
                        ),
                        BoxShadow(
                          color: Colors.white.withOpacity(0.05),
                          blurRadius: 1,
                          offset: const Offset(-1, -1),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(phoneW * 0.025),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(borderRadius * 0.85),
                        child: Stack(children: [
                          // Layar Flutter
                          MaterialApp(
                            debugShowCheckedModeBanner: false,
                            theme: _appTheme,
                            home: const SplashScreen(),
                          ),
                          // Dynamic Island
                          Positioned(
                            top: phoneH * 0.012,
                            left: 0, right: 0,
                            child: Center(
                              child: Container(
                                width: phoneW * 0.25,
                                height: phoneH * 0.025,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _sideButton(double width, double height) {
    return Container(
      width: width, height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF2a2a2a),
        borderRadius: BorderRadius.circular(width / 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 4,
            offset: const Offset(-1, 0),
          ),
        ],
      ),
    );
  }
}