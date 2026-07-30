import 'package:flutter/material.dart';
import 'detail.dart';
import 'main.dart';

class DestinationListScreen extends StatefulWidget {
  const DestinationListScreen({super.key});

  @override
  State<DestinationListScreen> createState() => _DestinationListScreenState();
}

class _DestinationListScreenState extends State<DestinationListScreen> {
  String searchText = "";
  String? selectedTab;

  final List<Map<String, dynamic>> destinasi = [
    {"image": "assets/images/minangrua.jpeg", "title": "Pantai Minang Rua", "location": "Lampung Selatan", "price": 10000, "rating": 4.6, "kategori": "pantai"},
    {"image": "assets/images/gigihiu.jpg", "title": "Pantai Gigi Hiu", "location": "Tanggamus", "price": 15000, "rating": 4.7, "kategori": "pantai"},
    {"image": "assets/images/walur.jpeg", "title": "Pantai Walur", "location": "Pesisir Barat", "price": 15000, "rating": 4.5, "kategori": "pantai"},
    {"image": "assets/images/mandiri.jpg", "title": "Pantai Mandiri", "location": "Pesisir Barat", "price": 15000, "rating": 4.4, "kategori": "pantai"},
    {"image": "assets/images/batulapis.jpg", "title": "Pantai Batu Lapis", "location": "Krui", "price": 10000, "rating": 4.3, "kategori": "pantai"},
    {"image": "assets/images/labuhanjukung.jpeg", "title": "Pantai Labuhan Jukung", "location": "Krui", "price": 15000, "rating": 4.5, "kategori": "pantai"},
    {"image": "assets/images/karangnyimbor.jpeg", "title": "Pantai Karang Nyimbor", "location": "Pesisir Barat", "price": 15000, "rating": 4.6, "kategori": "pantai"},
    {"image": "assets/images/tanjungsetia.jpeg", "title": "Pantai Tanjung Setia", "location": "Lampung Selatan", "price": 10000, "rating": 4.3, "kategori": "pantai"},
    {"image": "assets/images/ketapang.jpeg", "title": "Pantai Ketapang", "location": "Pesawaran", "price": 10000, "rating": 4.4, "kategori": "pantai"},
    {"image": "assets/images/dewimandapa.jpeg", "title": "Pantai Dewi Mandapa", "location": "Pesawaran", "price": 20000, "rating": 4.5, "kategori": "pantai"},
    {"image": "assets/images/gunung pesagi.jpg", "title": "Gunung Pesagi", "location": "Lampung Barat", "price": 20000, "rating": 4.6, "kategori": "gunung"},
    {"image": "assets/images/gunung seminung.png", "title": "Gunung Seminung", "location": "Lampung Barat", "price": 20000, "rating": 4.5, "kategori": "gunung"},
    {"image": "assets/images/rajabasa.jpeg", "title": "Gunung Rajabasa", "location": "Lampung Selatan", "price": 15000, "rating": 4.4, "kategori": "gunung"},
    {"image": "assets/images/betung.jpeg", "title": "Gunung Betung", "location": "Pesawaran", "price": 15000, "rating": 4.3, "kategori": "gunung"},
    {"image": "assets/images/tanggamus.jpeg", "title": "Gunung Tanggamus", "location": "Tanggamus", "price": 20000, "rating": 4.6, "kategori": "gunung"},
    {"image": "assets/images/ratai.jpeg", "title": "Gunung Ratai", "location": "Pesawaran", "price": 15000, "rating": 4.3, "kategori": "gunung"},
    {"image": "assets/images/pesawaran.jpeg", "title": "Gunung Pesawaran", "location": "Pesawaran", "price": 15000, "rating": 4.2, "kategori": "gunung"},
    {"image": "assets/images/bukitbarisan.jpeg", "title": "Bukit Barisan Selatan", "location": "Lampung Barat", "price": 20000, "rating": 4.7, "kategori": "gunung"},
    {"image": "assets/images/sekincau.jpeg", "title": "Gunung Sekincau", "location": "Lampung Barat", "price": 15000, "rating": 4.4, "kategori": "gunung"},
    {"image": "assets/images/punggur.jpeg", "title": "Gunung Punggur", "location": "Way Kanan", "price": 10000, "rating": 4.1, "kategori": "gunung"},
  ];

  List<Map<String, dynamic>> get filtered => destinasi.where((item) {
    bool matchSearch = item["title"].toLowerCase().contains(searchText.toLowerCase());
    bool matchTab = selectedTab == null || item["kategori"] == selectedTab;
    return matchSearch && matchTab;
  }).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.cardBorder),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDark, size: 18),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    "Destinasi Lampung",
                    style: TextStyle(
                      color: AppTheme.textDark,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                ),
                child: TextField(
                  onChanged: (v) => setState(() => searchText = v),
                  style: const TextStyle(color: AppTheme.textDark, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: "Cari destinasi...",
                    hintStyle: TextStyle(color: AppTheme.textMuted),
                    prefixIcon: Icon(Icons.search_rounded, color: AppTheme.textMuted, size: 20),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Tab filters
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _buildTab(null, "Semua"),
                  const SizedBox(width: 8),
                  _buildTab("pantai", "🏖  Pantai"),
                  const SizedBox(width: 8),
                  _buildTab("gunung", "⛰  Gunung"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Count
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "${filtered.length} destinasi ditemukan",
                    style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final d = filtered[index];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(
                      builder: (_) => DetailDestinasiScreen(data: d),
                    )),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.06)),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            child: Image.asset(d["image"], width: 95, height: 95, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  d["title"],
                                  style: const TextStyle(
                                    color: AppTheme.textDark,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on_rounded, color: AppTheme.textMuted, size: 12),
                                    const SizedBox(width: 2),
                                    Text(d["location"], style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: AppTheme.gold.withOpacity(0.15),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.star_rounded, color: AppTheme.gold, size: 12),
                                          const SizedBox(width: 3),
                                          Text(
                                            "${d["rating"]}",
                                            style: const TextStyle(color: AppTheme.gold, fontSize: 11, fontWeight: FontWeight.w600),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      "Rp ${d["price"]}",
                                      style: const TextStyle(
                                        color: AppTheme.primary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String? value, String label) {
    bool active = selectedTab == value;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppTheme.roseGold : AppTheme.cardDark,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active ? AppTheme.roseGold : Colors.white.withOpacity(0.08),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : AppTheme.textMuted,
            fontSize: 13,
            fontWeight: active ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
