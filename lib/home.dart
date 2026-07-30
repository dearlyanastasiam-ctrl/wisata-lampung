import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'detail.dart';
import 'destinasi_list.dart';
import 'login.dart';
import 'main.dart';
import 'bookingservice.dart';
import 'notifikasi.dart';

final _supabase = Supabase.instance.client;

// ─── Main Shell ───────────────────────────────────────────────
class MainShell extends StatefulWidget {
  final String userName;
  const MainShell({super.key, required this.userName});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  String? _profileImagePath;

  void _updateProfileImage(String path) {
    setState(() => _profileImagePath = path);
  }

  List<Widget> get _pages => [
        HomeScreen(userName: widget.userName),
        const FavoriteScreen(),
        ProfileScreen(
          userName: widget.userName,
          profileImagePath: _profileImagePath,
          onImageChanged: _updateProfileImage,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_rounded, Icons.home_outlined, "Home"),
                _buildNavItem(1, Icons.favorite_rounded, Icons.favorite_border_rounded, "Favorit"),
                _buildNavItem(2, Icons.person_rounded, Icons.person_outline_rounded, "Profil"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData activeIcon, IconData inactiveIcon, String label) {
    final bool isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : inactiveIcon,
              color: isActive ? AppTheme.primary : AppTheme.textMuted,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppTheme.primary : AppTheme.textMuted,
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Home Tab ─────────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  final String userName;
  const HomeScreen({super.key, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedKategori;
  final _service = BookingService();
  Set<String> _favoriteNames = {};

  final List<Map<String, dynamic>> destinations = [
    {'name': 'Pantai Minang Rua', 'kategori': 'pantai', 'image': 'assets/images/minangrua.jpeg', 'rating': 4.6, 'price': 10000, 'location': 'Lampung Selatan'},
    {'name': 'Pantai Gigi Hiu', 'kategori': 'pantai', 'image': 'assets/images/gigihiu.jpg', 'rating': 4.7, 'price': 15000, 'location': 'Tanggamus'},
    {'name': 'Gunung Pesagi', 'kategori': 'gunung', 'image': 'assets/images/pesagi.jpeg', 'rating': 4.6, 'price': 20000, 'location': 'Lampung Barat'},
    {'name': 'Gunung Seminung', 'kategori': 'gunung', 'image': 'assets/images/seminung.jpeg', 'rating': 4.5, 'price': 20000, 'location': 'Lampung Barat'},
  ];

  List<Map<String, dynamic>> get filteredList => destinations.where((item) {
        return selectedKategori == null || item['kategori'] == selectedKategori;
      }).toList();

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;
    final data = await _supabase
        .from('favorites')
        .select('destination_name')
        .eq('user_id', userId);
    if (mounted) {
      setState(() {
        _favoriteNames = (data as List).map((e) => e['destination_name'] as String).toSet();
      });
    }
  }

  Future<void> _toggleFavorite(Map<String, dynamic> d) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;
    final name = d['name'] as String;
    final isFav = _favoriteNames.contains(name);

    setState(() {
      if (isFav) {
        _favoriteNames.remove(name);
      } else {
        _favoriteNames.add(name);
      }
    });

    try {
      if (isFav) {
        await _supabase
            .from('favorites')
            .delete()
            .eq('user_id', userId)
            .eq('destination_name', name);
      } else {
        await _supabase.from('favorites').insert({
          'user_id': userId,
          'destination_name': name,
          'destination_image': d['image'],
          'destination_location': d['location'],
          'destination_rating': d['rating'],
          'destination_price': d['price'],
        });
      }
    } catch (e) {
      // rollback jika gagal
      setState(() {
        if (isFav) {
          _favoriteNames.add(name);
        } else {
          _favoriteNames.remove(name);
        }
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Gagal ${isFav ? 'menghapus' : 'menambah'} favorit"),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.all(16),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildSectionLabel("Destinasi Populer", showAll: false),
            const SizedBox(height: 14),
            _buildPopularList(),
            const SizedBox(height: 28),
            _buildCategorySection(),
            const SizedBox(height: 28),
            _buildSectionLabel("Rekomendasi Untukmu", showAll: true),
            const SizedBox(height: 14),
            _buildRecommendList(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final displayName = widget.userName.isNotEmpty
        ? widget.userName[0].toUpperCase() + widget.userName.substring(1)
        : 'Penjelajah';

    final unread = _service.unreadCount;

    return Stack(
      children: [
        SizedBox(
          height: 310,
          width: double.infinity,
          child: Image.network(
            'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1200&q=80',
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: AppTheme.primarySoft,
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppTheme.primary,
                    strokeWidth: 2,
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Image.asset(
                'assets/images/gigihiu.jpg',
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              );
            },
          ),
        ),
        Container(
          height: 310,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.background,
                AppTheme.background.withOpacity(0.55),
                Colors.transparent,
              ],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              stops: const [0.0, 0.45, 1.0],
            ),
          ),
        ),
        Positioned(
          top: 0, left: 0, right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.primary.withOpacity(0.2)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.location_on_rounded, color: AppTheme.rose, size: 14),
                        SizedBox(width: 4),
                        Text(
                          "Lampung, ID",
                          style: TextStyle(
                            color: AppTheme.textDark,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NotifikasiScreen(),
                        ),
                      );
                      setState(() {});
                    },
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 38, height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppTheme.primary.withOpacity(0.15),
                            ),
                          ),
                          child: const Icon(
                            Icons.notifications_rounded,
                            color: AppTheme.textDark,
                            size: 20,
                          ),
                        ),
                        if (unread > 0)
                          Positioned(
                            top: -5, right: -5,
                            child: Container(
                              width: 18, height: 18,
                              decoration: const BoxDecoration(
                                color: Colors.redAccent,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  unread > 9 ? '9+' : '$unread',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 20, left: 20, right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 4, height: 16,
                    decoration: BoxDecoration(
                      color: AppTheme.rose,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Selamat Datang, $displayName ✨",
                    style: TextStyle(
                      color: AppTheme.textDark.withOpacity(0.8),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                "Explore Lampung",
                style: TextStyle(
                  color: AppTheme.textDark,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Temukan keajaiban tersembunyi Lampung",
                style: TextStyle(color: AppTheme.textMid, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionLabel(String title, {required bool showAll}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              title,
              style: const TextStyle(
                color: AppTheme.textDark,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.3,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          if (showAll) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DestinationListScreen()),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: AppTheme.primarySoft,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
                ),
                child: const Text(
                  "Lihat Semua",
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPopularList() {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: destinations.take(3).length,
        itemBuilder: (context, index) {
          final d = destinations[index];
          final isFav = _favoriteNames.contains(d['name']);
          return GestureDetector(
            onTap: () => _openDetail(d),
            child: Container(
              width: 165,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.12),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(d['image'], fit: BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10, right: 10,
                      child: GestureDetector(
                        onTap: () => _toggleFavorite(d),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 32, height: 32,
                          decoration: BoxDecoration(
                            color: isFav
                                ? AppTheme.rose.withOpacity(0.9)
                                : Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                            color: isFav ? Colors.white : AppTheme.rose,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10, left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star_rounded, color: AppTheme.gold, size: 12),
                            const SizedBox(width: 2),
                            Text(
                              "${d['rating']}",
                              style: const TextStyle(
                                color: AppTheme.textDark,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 14, left: 12, right: 12,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d['name'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.location_on_rounded, color: Colors.white70, size: 11),
                              const SizedBox(width: 2),
                              Expanded(
                                child: Text(
                                  d['location'],
                                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategorySection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Kategori",
            style: TextStyle(
              color: AppTheme.textDark,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildCategoryChip(null, Icons.apps_rounded, "Semua"),
              _buildCategoryChip("pantai", Icons.waves_rounded, "Pantai"),
              _buildCategoryChip("gunung", Icons.terrain_rounded, "Gunung"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String? value, IconData icon, String label) {
    bool active = selectedKategori == value;
    return GestureDetector(
      onTap: () => setState(() => selectedKategori = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          gradient: active
              ? const LinearGradient(
                  colors: [AppTheme.primary, AppTheme.rose],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(colors: [Colors.white, Colors.white]),
          color: active ? null : AppTheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? Colors.transparent : AppTheme.cardBorder),
          boxShadow: active
              ? [BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))]
              : [BoxShadow(color: AppTheme.cardBorder.withOpacity(0.5), blurRadius: 6, offset: const Offset(0, 2))],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: active ? Colors.white : AppTheme.textMuted, size: 18),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                color: active ? Colors.white : AppTheme.textMid,
                fontWeight: active ? FontWeight.w600 : FontWeight.normal,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final d = filteredList[index];
        final isFav = _favoriteNames.contains(d['name']);
        return GestureDetector(
          onTap: () => _openDetail(d),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.cardBorder),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.cardBorder.withOpacity(0.6),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                  child: Image.asset(d['image'], width: 95, height: 95, fit: BoxFit.cover),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        d['name'],
                        style: const TextStyle(
                          color: AppTheme.textDark,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded, color: AppTheme.textMuted, size: 12),
                          const SizedBox(width: 2),
                          Flexible(
                            child: Text(
                              d['location'],
                              style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, color: AppTheme.gold, size: 14),
                          const SizedBox(width: 3),
                          Text(
                            "${d['rating']}",
                            style: const TextStyle(
                              color: AppTheme.textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => _toggleFavorite(d),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: isFav ? AppTheme.roseLight : AppTheme.primarySoft,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                color: isFav ? AppTheme.rose : AppTheme.primary,
                                size: 16,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppTheme.primarySoft,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppTheme.primary.withOpacity(0.2)),
                            ),
                            child: Text(
                              "Rp ${d['price']}",
                              style: const TextStyle(
                                color: AppTheme.primary,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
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
    );
  }

  void _openDetail(Map<String, dynamic> d) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailDestinasiScreen(data: {
          "title": d['name'],
          "location": d['location'] ?? "Lampung",
          "price": d['price'] ?? 15000,
          "rating": d['rating'] ?? 4.5,
          "image": d['image'],
        }),
      ),
    );
  }
}

// ─── Favorite Tab ─────────────────────────────────────────────
class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<Map<String, dynamic>> _favorites = [];
  bool _loading = true;
  RealtimeChannel? _channel;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _subscribeRealtime();
  }

  @override
  void dispose() {
    _channel?.unsubscribe();
    super.dispose();
  }

  Future<void> _loadFavorites() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      setState(() => _loading = false);
      return;
    }
    final data = await _supabase
        .from('favorites')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    if (mounted) {
      setState(() {
        _favorites = List<Map<String, dynamic>>.from(data);
        _loading = false;
      });
    }
  }

  void _subscribeRealtime() {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;
    _channel = _supabase
        .channel('favorites_$userId')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'favorites',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: userId,
          ),
          callback: (_) => _loadFavorites(),
        )
        .subscribe();
  }

  Future<void> _removeFavorite(String name) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;
    await _supabase
        .from('favorites')
        .delete()
        .eq('user_id', userId)
        .eq('destination_name', name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Favorit Saya",
                    style: TextStyle(
                      color: AppTheme.textDark,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Tempat-tempat impianmu",
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _loading
                  ? const Center(
                      child: CircularProgressIndicator(color: AppTheme.primary, strokeWidth: 2),
                    )
                  : _favorites.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 80, height: 80,
                                decoration: BoxDecoration(
                                  color: AppTheme.roseLight,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppTheme.rose.withOpacity(0.3)),
                                ),
                                child: const Icon(Icons.favorite_border_rounded,
                                    color: AppTheme.rose, size: 36),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                "Belum ada favorit",
                                style: TextStyle(
                                  color: AppTheme.textDark,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "Tap ♡ di destinasi untuk\nmenambah ke favorit",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppTheme.textMuted,
                                  fontSize: 13,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: _favorites.length,
                          itemBuilder: (context, index) {
                            final f = _favorites[index];
                            return Dismissible(
                              key: Key(f['destination_name']),
                              direction: DismissDirection.endToStart,
                              onDismissed: (_) => _removeFavorite(f['destination_name']),
                              background: Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 20),
                                child: const Icon(Icons.delete_rounded, color: Colors.white),
                              ),
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color: AppTheme.surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: AppTheme.cardBorder),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.cardBorder.withOpacity(0.6),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        bottomLeft: Radius.circular(20),
                                      ),
                                      child: Image.asset(
                                        f['destination_image'] ?? 'assets/images/gigihiu.jpg',
                                        width: 95, height: 95,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Container(
                                          width: 95, height: 95,
                                          color: AppTheme.primarySoft,
                                          child: const Icon(Icons.image_rounded, color: AppTheme.primary),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            f['destination_name'] ?? '',
                                            style: const TextStyle(
                                              color: AppTheme.textDark,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          Row(children: [
                                            const Icon(Icons.location_on_rounded,
                                                color: AppTheme.textMuted, size: 12),
                                            const SizedBox(width: 2),
                                            Flexible(
                                              child: Text(
                                                f['destination_location'] ?? '',
                                                style: const TextStyle(
                                                    color: AppTheme.textMuted, fontSize: 12),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ]),
                                          const SizedBox(height: 7),
                                          Row(children: [
                                            const Icon(Icons.star_rounded,
                                                color: AppTheme.gold, size: 14),
                                            const SizedBox(width: 3),
                                            Text(
                                              "${f['destination_rating'] ?? ''}",
                                              style: const TextStyle(
                                                color: AppTheme.textDark,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const Spacer(),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 8, vertical: 3),
                                              decoration: BoxDecoration(
                                                color: AppTheme.primarySoft,
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                    color: AppTheme.primary.withOpacity(0.2)),
                                              ),
                                              child: Text(
                                                "Rp ${f['destination_price'] ?? ''}",
                                                style: const TextStyle(
                                                  color: AppTheme.primary,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                          ]),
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
}

// ─── Profile Tab ──────────────────────────────────────────────
class ProfileScreen extends StatefulWidget {
  final String userName;
  final String? profileImagePath;
  final ValueChanged<String> onImageChanged;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.profileImagePath,
    required this.onImageChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? picked =
          await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
      if (picked != null) widget.onImageChanged(picked.path);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal memilih foto")),
      );
    }
  }

  String get displayName {
    final n = widget.userName;
    return n.isNotEmpty ? n[0].toUpperCase() + n.substring(1) : 'Penjelajah';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 30, 20, 30),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primarySoft,
                      const Color(0xFFEAF7F3),
                      AppTheme.background,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            width: 96, height: 96,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [AppTheme.primary, AppTheme.rose],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primary.withOpacity(0.3),
                                  blurRadius: 20,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: widget.profileImagePath != null
                                ? ClipOval(
                                    child: Image.file(
                                      File(widget.profileImagePath!),
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : const Icon(Icons.person_rounded,
                                    color: Colors.white, size: 46),
                          ),
                        ),
                        GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            width: 30, height: 30,
                            decoration: BoxDecoration(
                              color: AppTheme.rose,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.rose.withOpacity(0.4),
                                  blurRadius: 6,
                                )
                              ],
                            ),
                            child: const Icon(Icons.camera_alt_rounded,
                                color: Colors.white, size: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      displayName,
                      style: const TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Anggota Sejak 2025",
                      style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppTheme.cardBorder),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.cardBorder.withOpacity(0.6),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildStat("12", "Dikunjungi"),
                          Container(
                            width: 1, height: 32,
                            color: AppTheme.cardBorder,
                            margin: const EdgeInsets.symmetric(horizontal: 24),
                          ),
                          _buildStat("5", "Favorit"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Akun",
                      style: TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildMenuItem(
                      icon: Icons.person_outline_rounded,
                      title: "Edit Profil",
                      subtitle: "Ubah nama, foto, dan biodata",
                      onTap: () => _showEditProfile(context),
                    ),
                    _buildMenuItem(
                      icon: Icons.history_rounded,
                      title: "Riwayat Kunjungan",
                      subtitle: "Lihat tempat yang pernah dikunjungi",
                      onTap: () => _showRiwayatKunjungan(context),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Lainnya",
                      style: TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildMenuItem(
                      icon: Icons.settings_rounded,
                      title: "Pengaturan",
                      subtitle: "Atur preferensi aplikasi",
                      onTap: () => _showComingSoon(context, "Pengaturan"),
                    ),
                    _buildMenuItem(
                      icon: Icons.help_outline_rounded,
                      title: "Bantuan",
                      subtitle: "Pusat bantuan & FAQ",
                      onTap: () => _showComingSoon(context, "Bantuan"),
                    ),
                    _buildMenuItem(
                      icon: Icons.logout_rounded,
                      title: "Keluar",
                      subtitle: "Logout dari akun ini",
                      iconColor: AppTheme.rose,
                      onTap: () => _confirmLogout(context),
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

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppTheme.primary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.cardBorder),
          boxShadow: [
            BoxShadow(
              color: AppTheme.cardBorder.withOpacity(0.5),
              blurRadius: 6,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 42, height: 42,
              decoration: BoxDecoration(
                color: (iconColor ?? AppTheme.primary).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor ?? AppTheme.primary, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: AppTheme.textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                  Text(subtitle,
                      style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: AppTheme.textMuted.withOpacity(0.6), size: 20),
          ],
        ),
      ),
    );
  }

  void _showRiwayatKunjungan(BuildContext ctx) {
    final List<Map<String, dynamic>> riwayat = [
      {'name': 'Pantai Gigi Hiu', 'location': 'Tanggamus', 'date': '28 Apr 2025', 'image': 'assets/images/gigihiu.jpg'},
      {'name': 'Gunung Pesagi', 'location': 'Lampung Barat', 'date': '15 Mar 2025', 'image': 'assets/images/pesagi.jpeg'},
      {'name': 'Pantai Minang Rua', 'location': 'Lampung Selatan', 'date': '02 Feb 2025', 'image': 'assets/images/minangrua.jpeg'},
      {'name': 'Gunung Seminung', 'location': 'Lampung Barat', 'date': '10 Jan 2025', 'image': 'assets/images/seminung.jpeg'},
    ];

    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.cardBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.primarySoft,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.history_rounded, color: AppTheme.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Riwayat Kunjungan",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: AppTheme.cardBorder),
              Expanded(
                child: ListView.separated(
                  controller: controller,
                  padding: const EdgeInsets.all(16),
                  itemCount: riwayat.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) {
                    final r = riwayat[i];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.background,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppTheme.cardBorder),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(r['image'],
                                width: 60, height: 60, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(r['name'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: AppTheme.textDark)),
                                const SizedBox(height: 3),
                                Row(children: [
                                  const Icon(Icons.location_on_rounded,
                                      size: 12, color: AppTheme.textMuted),
                                  const SizedBox(width: 2),
                                  Text(r['location'],
                                      style: const TextStyle(
                                          fontSize: 12, color: AppTheme.textMuted)),
                                ]),
                                const SizedBox(height: 3),
                                Row(children: [
                                  const Icon(Icons.calendar_today_rounded,
                                      size: 12, color: AppTheme.primary),
                                  const SizedBox(width: 4),
                                  Text(r['date'],
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.primary,
                                          fontWeight: FontWeight.w500)),
                                ]),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.roseLight,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text("Dikunjungi",
                                style: TextStyle(
                                    fontSize: 10,
                                    color: AppTheme.rose,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext ctx, String name) {
    ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(
        content: Text("$name – Segera hadir!"),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _showEditProfile(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 24, right: 24, top: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: AppTheme.cardBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Edit Profil",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.primarySoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.photo_library_rounded, color: AppTheme.primary),
              ),
              title: const Text("Pilih dari Galeri",
                  style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text("Pilih foto dari galeri kamu"),
              onTap: () {
                Navigator.pop(ctx);
                _pickImage();
              },
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.roseLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.camera_alt_rounded, color: AppTheme.rose),
              ),
              title: const Text("Buka Kamera",
                  style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text("Ambil foto langsung"),
              onTap: () async {
                Navigator.pop(ctx);
                try {
                  final XFile? picked = await _picker.pickImage(
                      source: ImageSource.camera, imageQuality: 80);
                  if (picked != null) widget.onImageChanged(picked.path);
                } catch (_) {}
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext ctx) {
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Keluar", style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text("Apakah kamu yakin ingin keluar dari akun ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal", style: TextStyle(color: AppTheme.textMuted)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).popUntil((r) => r.isFirst);
              Navigator.pushReplacement(
                ctx,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.rose,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("Keluar"),
          ),
        ],
      ),
    );
  }
}