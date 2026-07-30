import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'booking.dart';
import 'main.dart';

class DetailDestinasiScreen extends StatelessWidget {
  final Map<String, dynamic> data;
  const DetailDestinasiScreen({super.key, required this.data});

  // Google Maps links per destination
  static const Map<String, String> _mapsLinks = {
    "Pantai Minang Rua":
        "https://maps.google.com/?q=Pantai+Minang+Rua+Lampung+Selatan",
    "Pantai Gigi Hiu":
        "https://maps.google.com/?q=Pantai+Gigi+Hiu+Tanggamus+Lampung",
    "Gunung Pesagi":
        "https://maps.google.com/?q=Gunung+Pesagi+Lampung+Barat",
    "Gunung Seminung":
        "https://maps.google.com/?q=Gunung+Seminung+Danau+Ranau+Lampung",
    "Pantai Walur":
        "https://maps.google.com/?q=Pantai+Walur+Pesisir+Barat+Lampung",
    "Bukit Barisan Selatan":
        "https://maps.google.com/?q=Taman+Nasional+Bukit+Barisan+Selatan",
  };

  // Static map preview coordinates
  static const Map<String, Map<String, double>> _coords = {
    "Pantai Minang Rua":   {"lat": -5.7430, "lng": 105.5620},
    "Pantai Gigi Hiu":     {"lat": -5.6610, "lng": 104.7810},
    "Gunung Pesagi":       {"lat": -4.9290, "lng": 104.1880},
    "Gunung Seminung":     {"lat": -4.7820, "lng": 103.9340},
    "Pantai Walur":        {"lat": -5.3400, "lng": 103.6640},
    "Bukit Barisan Selatan": {"lat": -5.3670, "lng": 104.1980},
  };

  String getDeskripsi(String title) {
    const Map<String, String> desc = {
      "Pantai Minang Rua":
          "Pantai Minang Rua adalah permata tersembunyi di pesisir Lampung Selatan yang menawarkan keindahan alam yang belum banyak terjamah. Hamparan pasir putih lembut yang berpadu dengan birunya air laut menjadi daya tarik utama yang memanjakan mata setiap pengunjung. Ombak yang tenang dan angin semilir menciptakan suasana sempurna untuk healing dan melepas penat dari rutinitas sehari-hari.\n\nSunset di Pantai Minang Rua terkenal sangat memukau — langit berubah menjadi kanvas lukisan alam dengan gradasi oranye, merah muda, dan ungu yang menakjubkan.",

      "Pantai Gigi Hiu":
          "Pantai Gigi Hiu adalah salah satu destinasi paling ikonik di Lampung yang terkenal dengan formasi batu karang dramatis yang menyerupai deretan gigi hiu raksasa. Bebatuan karang hitam yang menjulang tegak di tepian pantai menciptakan siluet yang sangat memukau, terutama saat dihempas ombak besar.\n\nTempat ini adalah surga bagi para fotografer dan pecinta alam yang ingin mendapatkan foto spektakuler.",

      "Pantai Walur":
          "Tersembunyi di antara lebatnya hutan tropis Pesisir Barat, Pantai Walur hadir sebagai oasis ketenangan yang memikat jiwa. Garis pantainya yang panjang dihiasi pasir berwarna keemasan yang lembut, sementara air lautnya yang jernih memantulkan cahaya matahari bagai berlian bertaburan.\n\nPantai Walur juga terkenal sebagai lokasi surfing yang mulai diminati wisatawan mancanegara.",

      "Gunung Pesagi":
          "Gunung Pesagi berdiri megah sebagai puncak tertinggi di Lampung Barat dengan ketinggian sekitar 2.262 meter di atas permukaan laut. Gunung suci ini memiliki nilai budaya yang sangat dalam bagi masyarakat Lampung. Mendaki Gunung Pesagi bukan sekadar petualangan fisik, melainkan sebuah perjalanan spiritual.\n\nJalur pendakiannya melewati hutan tropis lebat yang masih sangat alami dengan keanekaragaman hayati yang luar biasa.",

      "Gunung Seminung":
          "Gunung Seminung adalah salah satu gunung berapi aktif yang berdiri anggun di tepi Danau Ranau dengan ketinggian sekitar 1.881 meter. Kombinasi antara danau dan gunung yang berpadu dalam satu lanskap menciptakan pemandangan yang luar biasa indah.\n\nJalur trekking menuju puncak Seminung dipenuhi flora endemik yang hanya bisa ditemukan di ekosistem unik ini.",

      "Bukit Barisan Selatan":
          "Taman Nasional Bukit Barisan Selatan adalah salah satu warisan alam dunia yang telah diakui UNESCO sebagai Situs Warisan Dunia. Membentang sepanjang lebih dari 350.000 hektar, kawasan ini merupakan salah satu hutan hujan tropis terakhir yang masih terjaga di Asia Tenggara.\n\nDi dalamnya badak sumatera, harimau sumatera, dan gajah sumatera menjalani kehidupan alaminya.",
    };
    return desc[title] ??
        "Destinasi menakjubkan ini menyimpan keindahan alam khas Lampung yang masih sangat alami dan terjaga. Setiap sudut destinasi ini menawarkan pengalaman unik yang akan membekas lama dalam ingatan.";
  }

  Future<void> _openMaps(String title) async {
    final link = _mapsLinks[title] ??
        "https://maps.google.com/?q=${Uri.encodeComponent(title + " Lampung")}";
    final uri = Uri.parse(link);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final String title = data["title"] ?? "";
    final String location = data["location"] ?? "Lampung";
    final double rating = (data["rating"] is double)
        ? data["rating"]
        : (data["rating"] as num).toDouble();
    final int price = (data["price"] is int)
        ? data["price"]
        : int.tryParse(
                data["price"].toString().replaceAll(RegExp(r'[^0-9]'), '')) ??
            0;
    final String image = data["image"] ?? "";
    final bool isPantai = title.toLowerCase().contains("pantai");
    final coords = _coords[title];

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero image
                SizedBox(
                  height: 340,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(image, fit: BoxFit.cover),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppTheme.background,
                              AppTheme.background.withOpacity(0.3),
                              Colors.transparent,
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            stops: const [0.0, 0.4, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category tag
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppTheme.primarySoft,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: AppTheme.primary.withOpacity(0.35)),
                        ),
                        child: Text(
                          isPantai ? "🏖  PANTAI" : "⛰  GUNUNG",
                          style: const TextStyle(
                            color: AppTheme.primary,
                            fontSize: 10,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      Text(
                        title,
                        style: const TextStyle(
                          color: AppTheme.textDark,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 8),

                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded,
                              color: AppTheme.rose, size: 14),
                          const SizedBox(width: 4),
                          Text(location,
                              style: const TextStyle(
                                  color: AppTheme.textMid, fontSize: 13)),
                        ],
                      ),

                      const SizedBox(height: 22),

                      // Stats row
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppTheme.cardBorder),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.cardBorder.withOpacity(0.6),
                              blurRadius: 14,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            _buildStat(
                              icon: Icons.star_rounded,
                              iconColor: AppTheme.gold,
                              label: "Rating",
                              value: "$rating / 5",
                            ),
                            _buildDivider(),
                            _buildStat(
                              icon: Icons.payments_outlined,
                              iconColor: AppTheme.rose,
                              label: "Tiket Masuk",
                              value: "Rp $price",
                            ),
                            _buildDivider(),
                            _buildStat(
                              icon: isPantai
                                  ? Icons.pool_rounded
                                  : Icons.hiking_rounded,
                              iconColor: AppTheme.primary,
                              label: isPantai ? "Aktivitas" : "Kesulitan",
                              value: isPantai ? "Renang & Foto" : "Menengah",
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 26),

                      // Description
                      _buildSectionHeader("Tentang Tempat Ini", AppTheme.primary),
                      const SizedBox(height: 12),
                      Text(
                        getDeskripsi(title),
                        style: const TextStyle(
                          color: AppTheme.textMid,
                          fontSize: 14,
                          height: 1.75,
                        ),
                      ),

                      const SizedBox(height: 26),

                      // Maps Section
                      _buildSectionHeader("Lokasi di Peta", AppTheme.rose),
                      const SizedBox(height: 14),
                      _buildMapCard(title, location, coords, context),

                      const SizedBox(height: 26),

                      // Tips
                      _buildSectionHeader("Tips Perjalanan", AppTheme.primary),
                      const SizedBox(height: 14),
                      _buildTipCard(
                        Icons.wb_sunny_rounded,
                        "Waktu Terbaik",
                        isPantai
                            ? "Kunjungi saat pagi hari (06.00–09.00) untuk menikmati suasana tenang, atau sore hari untuk menyaksikan sunset yang indah."
                            : "Musim kemarau (April–Oktober) adalah waktu ideal untuk mendaki. Mulai pendakian dini hari agar tiba di puncak sebelum kabut tebal datang.",
                      ),
                      const SizedBox(height: 10),
                      _buildTipCard(
                        Icons.backpack_rounded,
                        "Persiapan Wajib",
                        isPantai
                            ? "Bawa sunscreen, pakaian ganti, dan air minum yang cukup. Hindari membawa plastik sekali pakai untuk menjaga kebersihan pantai."
                            : "Siapkan sepatu treking, jaket tebal, headlamp, dan bekal makanan bergizi. Selalu informasikan rencana pendakianmu kepada orang terpercaya.",
                      ),
                      const SizedBox(height: 10),
                      _buildTipCard(
                        Icons.directions_car_rounded,
                        "Akses & Transportasi",
                        isPantai
                            ? "Dapat ditempuh dengan kendaraan pribadi maupun sewa. Jalan menuju lokasi sudah cukup baik namun beberapa bagian masih berupa jalan tanah."
                            : "Gunakan kendaraan roda dua atau SUV untuk medan yang menantang. Tersedia pemandu lokal yang berpengalaman dan sangat direkomendasikan.",
                      ),

                      const SizedBox(height: 110),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Back button & favorite
          Positioned(
            top: 0, left: 0, right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.cardBorder),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 8)
                          ],
                        ),
                        child: const Icon(Icons.arrow_back_ios_new_rounded,
                            color: AppTheme.textDark, size: 18),
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.cardBorder),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 8)
                        ],
                      ),
                      child: const Icon(Icons.favorite_border_rounded,
                          color: AppTheme.rose, size: 20),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ✅ Bottom CTA — diperbaiki ukuran font & padding
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                border: Border(top: BorderSide(color: AppTheme.cardBorder)),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.cardBorder.withOpacity(0.6),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // ✅ Harga tiket — font dikecilkan
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Harga Tiket",
                        style: TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 11, // ← dari 12
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "Rp $price",
                        style: const TextStyle(
                          color: AppTheme.textDark,
                          fontSize: 16, // ← dari 20
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  // ✅ Tombol reservasi — font & padding dikecilkan
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => BookingScreen(data: data))),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(vertical: 11), // ← dari 14
                        shadowColor: AppTheme.primary.withOpacity(0.4),
                      ),
                      child: const Text(
                        "Reservasi Sekarang",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13, // ← dari 14
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapCard(String title, String location,
      Map<String, double>? coords, BuildContext context) {
    return GestureDetector(
      onTap: () => _openMaps(title),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppTheme.cardBorder),
          boxShadow: [
            BoxShadow(
              color: AppTheme.cardBorder.withOpacity(0.6),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Column(
            children: [
              if (coords != null)
                Stack(
                  children: [
                    Container(
                      height: 160,
                      width: double.infinity,
                      color: const Color(0xFFE8F4EA),
                      child: CustomPaint(
                        painter: _MapPlaceholderPainter(
                            coords['lat']!, coords['lng']!),
                      ),
                    ),
                    Positioned.fill(
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppTheme.rose,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                      color: AppTheme.rose.withOpacity(0.4),
                                      blurRadius: 12)
                                ],
                              ),
                              child: const Icon(Icons.location_on_rounded,
                                  color: Colors.white, size: 22),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black12, blurRadius: 4)
                                ],
                              ),
                              child: Text(
                                title,
                                style: const TextStyle(
                                    color: AppTheme.textDark,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10, right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.open_in_new_rounded,
                                size: 12, color: AppTheme.primary),
                            SizedBox(width: 4),
                            Text("Buka Maps",
                                style: TextStyle(
                                    color: AppTheme.primary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.roseLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.map_rounded,
                          color: AppTheme.rose, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              style: const TextStyle(
                                  color: AppTheme.textDark,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600)),
                          Text(location,
                              style: const TextStyle(
                                  color: AppTheme.textMuted, fontSize: 12)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primary, AppTheme.rose],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.navigation_rounded,
                              color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text("Arahkan",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color accentColor) {
    return Row(
      children: [
        Container(
          width: 4, height: 18,
          decoration: BoxDecoration(
            color: accentColor,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 16,
              fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildTipCard(IconData icon, String title, String content) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.cardBorder),
        boxShadow: [
          BoxShadow(
              color: AppTheme.cardBorder.withOpacity(0.5),
              blurRadius: 6,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38, height: 38,
            decoration: BoxDecoration(
              color: AppTheme.primarySoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(content,
                    style: const TextStyle(
                        color: AppTheme.textMid,
                        fontSize: 12,
                        height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  color: AppTheme.textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  color: AppTheme.textMuted, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(width: 1, height: 44, color: AppTheme.cardBorder);
  }
}

// Simple map background painter
class _MapPlaceholderPainter extends CustomPainter {
  final double lat;
  final double lng;
  _MapPlaceholderPainter(this.lat, this.lng);

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFE8F5E9);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bg);

    final grid = Paint()
      ..color = const Color(0xFFB2DFDB)
      ..strokeWidth = 0.8;
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
        Offset(0, size.height * 0.5), Offset(size.width, size.height * 0.5), road);
    canvas.drawLine(
        Offset(size.width * 0.5, 0), Offset(size.width * 0.5, size.height), road);

    final water = Paint()..color = const Color(0xFFB3E5FC).withOpacity(0.6);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(size.width * 0.55, size.height * 0.1,
                size.width * 0.35, size.height * 0.35),
            const Radius.circular(8)),
        water);

    final green = Paint()..color = const Color(0xFFA5D6A7).withOpacity(0.7);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(size.width * 0.05, size.height * 0.55,
                size.width * 0.3, size.height * 0.35),
            const Radius.circular(8)),
        green);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}