import 'dart:ui';
import 'package:flutter/material.dart';
import 'login.dart';
import 'main.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _bgController = PageController();
  final PageController _contentController = PageController();
  double page = 0;

  final List<Map<String, String>> data = [
    {
      "image": "assets/images/pantai.jpeg",
      "title": "Jelajahi Pantai",
      "desc": "Nikmati keindahan pantai Lampung\nyang memukau dan menakjubkan",
      "tag": "BEACH & COAST",
    },
    {
      "image": "assets/images/Indonesia Nature.jpg",
      "title": "Petualangan\nAlam",
      "desc": "Temukan pengalaman seru di pegunungan\ndan hutan tropis Lampung",
      "tag": "MOUNTAIN & FOREST",
    },
    {
      "image": "assets/images/booking.jpg",
      "title": "Booking\nMudah",
      "desc": "Pesan destinasi favoritmu\ndengan cepat & praktis",
      "tag": "EASY BOOKING",
    },
  ];

  @override
  void initState() {
    super.initState();
    _contentController.addListener(() {
      setState(() { page = _contentController.page ?? 0; });
      _bgController.jumpTo(_contentController.offset);
    });
  }

  @override
  void dispose() {
    _bgController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int currentIndex = page.round();

    return Scaffold(
      body: Stack(
        children: [
          // Background parallax
          IgnorePointer(
            child: PageView.builder(
              controller: _bgController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: data.length,
              itemBuilder: (context, index) {
                double offset = page - index;
                return Transform.translate(
                  offset: Offset(offset * 60, 0),
                  child: SizedBox.expand(
                    child: Image.asset(data[index]["image"]!, fit: BoxFit.cover),
                  ),
                );
              },
            ),
          ),

          // Dark overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.65),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                stops: const [0.0, 0.45, 1.0],
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Column(
              children: [
                // Top bar with skip
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Logo mark
                      Row(
                        children: [
                          Container(
                            width: 32, height: 32,
                            decoration: BoxDecoration(
                              color: AppTheme.roseGold,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.explore, color: Colors.white, size: 18),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "NusaTrip",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginScreen()),
                        ),
                        child: const Text(
                          "Lewati",
                          style: TextStyle(color: Colors.white60, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Cards
                SizedBox(
                  height: 320,
                  child: PageView.builder(
                    controller: _contentController,
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      double scale = (1 - (page - index).abs() * 0.12).clamp(0.88, 1.0);
                      double opacity = (1 - (page - index).abs() * 0.4).clamp(0.0, 1.0);
                      return Center(
                        child: Transform.scale(
                          scale: scale,
                          child: Opacity(
                            opacity: opacity,
                            child: _buildCard(index),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 32),

                // Dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(data.length, (i) {
                    bool active = i == currentIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: active ? 24 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: active ? AppTheme.gold : Colors.white30,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 32),

                // Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: currentIndex == data.length - 1
                            ? AppTheme.gold
                            : AppTheme.roseGold,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        if (currentIndex == data.length - 1) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                          );
                        } else {
                          _contentController.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOutCubic,
                          );
                        }
                      },
                      child: Text(
                        currentIndex == data.length - 1 ? "Mulai Jelajah  →" : "Lanjut  →",
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.gold.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.gold.withOpacity(0.4)),
                  ),
                  child: Text(
                    data[index]["tag"]!,
                    style: const TextStyle(
                      color: AppTheme.gold,
                      fontSize: 10,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  data[index]["title"]!,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  data[index]["desc"]!,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
