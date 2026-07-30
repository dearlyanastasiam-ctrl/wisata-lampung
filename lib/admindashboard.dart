import 'package:flutter/material.dart';
import 'bookingservice.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final BookingService _service = BookingService();
  bool _showAllBookings = false;

  final List<_DestStat> _destinations = const [
    _DestStat(name: 'Pantai Gigi Hiu',   location: 'Tanggamus',       imageAsset: 'assets/images/gigihiu.jpg',    count: 2, color: Color(0xFF10B981)),
    _DestStat(name: 'Pantai Minang Rua', location: 'Lampung Selatan', imageAsset: 'assets/images/minangrua.jpeg', count: 2, color: Color(0xFF0EA5E9)),
    _DestStat(name: 'Gunung Pesagi',     location: 'Lampung Barat',   imageAsset: 'assets/images/pesagi.jpeg',    count: 2, color: Color(0xFFF59E0B)),
    _DestStat(name: 'Danau Ranau',       location: 'Lampung Barat',   imageAsset: 'assets/images/seminung.jpeg',  count: 1, color: Color(0xFF8B5CF6)),
    _DestStat(name: 'Way Kambas',        location: 'Lampung Timur',   imageAsset: 'assets/images/pasirputih.jpg', count: 1, color: Color(0xFFEC4899)),
    _DestStat(name: 'Gunung Rajabasa',   location: 'Lampung Selatan', imageAsset: 'assets/images/rajabasa.jpeg',   count: 1, color: Color(0xFF14B8A6)),
  ];

  // ── Responsive helpers ──────────────────────────────────────
  bool _isDesktop(BuildContext ctx) =>
      MediaQuery.of(ctx).size.width >= 900;

  double _fs(BuildContext ctx, double mobile, double desktop) =>
      _isDesktop(ctx) ? desktop : mobile;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _service,
      builder: (context, _) {
        final isDesktop = _isDesktop(context);
        final pad = isDesktop
            ? const EdgeInsets.fromLTRB(28, 24, 28, 28)
            : const EdgeInsets.fromLTRB(12, 14, 12, 20);
        return SingleChildScrollView(
          padding: pad,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              SizedBox(height: isDesktop ? 20 : 14),
              _buildStatCards(context),
              SizedBox(height: isDesktop ? 24 : 16),
              _buildDestinationsSection(context),
              SizedBox(height: isDesktop ? 24 : 16),
              _buildRecentBookings(context),
            ],
          ),
        );
      },
    );
  }

  // ── Header ──────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    final isDesktop = _isDesktop(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Dashboard Admin',
                  style: TextStyle(
                      color: const Color(0xFF0F172A),
                      fontSize: isDesktop ? 24 : 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5)),
              const SizedBox(height: 2),
              Text('Selamat datang, Super Admin 👋',
                  style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: isDesktop ? 14 : 11)),
            ],
          ),
        ),
        Stack(
          children: [
            _iconBtn(Icons.notifications_outlined,
                size: isDesktop ? 44 : 30, iconSize: isDesktop ? 20 : 15,
                onTap: () {}),
            if (_service.unreadCount > 0)
              Positioned(
                right: 0, top: 0,
                child: Container(
                  width: isDesktop ? 18 : 13,
                  height: isDesktop ? 18 : 13,
                  decoration: const BoxDecoration(
                      color: Color(0xFFEF4444), shape: BoxShape.circle),
                  child: Center(
                    child: Text('${_service.unreadCount}',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: isDesktop ? 10 : 7,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 8),
        _iconBtn(Icons.refresh_rounded,
            size: isDesktop ? 44 : 30, iconSize: isDesktop ? 20 : 15,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: const Text('Data sudah real-time ✓'),
                backgroundColor: const Color(0xFF16A34A),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                margin: const EdgeInsets.all(10),
                duration: const Duration(seconds: 2),
              ));
            }),
      ],
    );
  }

  Widget _iconBtn(IconData icon,
      {required VoidCallback onTap,
      double size = 30,
      double iconSize = 15}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(size / 3.5),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 4,
                offset: const Offset(0, 2))
          ],
        ),
        child: Icon(icon, size: iconSize, color: const Color(0xFF475569)),
      ),
    );
  }

  // ── Stat Cards ──────────────────────────────────────────────
  Widget _buildStatCards(BuildContext context) {
    final isDesktop = _isDesktop(context);
    final stats = [
      _StatData(
          label: 'Total Booking',
          value: '${_service.totalBookings}',
          sub: '+${_service.menungguCount} menunggu',
          icon: Icons.receipt_long_rounded,
          color: const Color(0xFF2563EB),
          bg: const Color(0xFFEFF6FF)),
      _StatData(
          label: 'Menunggu',
          value: '${_service.menungguCount}',
          sub: 'Perlu tindakan',
          icon: Icons.hourglass_top_rounded,
          color: const Color(0xFFD97706),
          bg: const Color(0xFFFEF3C7)),
      _StatData(
          label: 'Dikonfirmasi',
          value: '${_service.dikonfirmasiCount}',
          sub: 'Berjalan',
          icon: Icons.check_circle_rounded,
          color: const Color(0xFF16A34A),
          bg: const Color(0xFFDCFCE7)),
      _StatData(
          label: 'Selesai',
          value: '${_service.selesaiCount}',
          sub: '${_service.dibatalkanCount} batal',
          icon: Icons.flag_rounded,
          color: const Color(0xFF7C3AED),
          bg: const Color(0xFFF3F0FF)),
    ];

    if (isDesktop) {
      // Desktop: 4 kartu sejajar dalam 1 baris
      return Row(
        children: stats
            .map((s) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: _buildStatCard(s, isDesktop: true),
                  ),
                ))
            .toList(),
      );
    }

    // Mobile: 2x2 grid
    return Column(children: [
      Row(children: [
        Expanded(child: _buildStatCard(stats[0])),
        const SizedBox(width: 8),
        Expanded(child: _buildStatCard(stats[1])),
      ]),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(child: _buildStatCard(stats[2])),
        const SizedBox(width: 8),
        Expanded(child: _buildStatCard(stats[3])),
      ]),
    ]);
  }

  Widget _buildStatCard(_StatData s, {bool isDesktop = false}) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 20 : 10,
          vertical: isDesktop ? 18 : 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isDesktop ? 16 : 12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
              color: s.color.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          Container(
            width: isDesktop ? 48 : 28,
            height: isDesktop ? 48 : 28,
            decoration: BoxDecoration(
                color: s.bg,
                borderRadius: BorderRadius.circular(isDesktop ? 14 : 8)),
            child: Icon(s.icon,
                color: s.color, size: isDesktop ? 24 : 14),
          ),
          SizedBox(width: isDesktop ? 14 : 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(s.value,
                    style: TextStyle(
                        color: s.color,
                        fontSize: isDesktop ? 28 : 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.5)),
                Text(s.label,
                    style: TextStyle(
                        color: const Color(0xFF64748B),
                        fontSize: isDesktop ? 13 : 9,
                        fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(s.sub,
                    style: TextStyle(
                        color: s.color.withOpacity(0.7),
                        fontSize: isDesktop ? 11 : 8,
                        fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Destinasi Terpopuler ────────────────────────────────────
  Widget _buildDestinationsSection(BuildContext context) {
    final isDesktop = _isDesktop(context);
    final cardW = isDesktop ? 160.0 : 110.0;
    final cardH = isDesktop ? 200.0 : 150.0;
    final imgH  = isDesktop ? 120.0 : 76.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Destinasi Terpopuler',
                style: TextStyle(
                    color: const Color(0xFF0F172A),
                    fontSize: isDesktop ? 18 : 12,
                    fontWeight: FontWeight.bold)),
            const Spacer(),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 12 : 7,
                  vertical: isDesktop ? 5 : 3),
              decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8)),
              child: Text('6 destinasi',
                  style: TextStyle(
                      color: const Color(0xFF2563EB),
                      fontSize: isDesktop ? 13 : 9,
                      fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        SizedBox(height: isDesktop ? 14 : 8),
        SizedBox(
          height: cardH,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _destinations.length,
            separatorBuilder: (_, __) =>
                SizedBox(width: isDesktop ? 14 : 8),
            itemBuilder: (_, i) =>
                _buildDestCard(_destinations[i], cardW, imgH, isDesktop),
          ),
        ),
      ],
    );
  }

  Widget _buildDestCard(
      _DestStat d, double cardW, double imgH, bool isDesktop) {
    return GestureDetector(
      onTap: () => _showDestDetail(d),
      child: Container(
        width: cardW,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(isDesktop ? 14 : 10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
                color: d.color.withOpacity(0.08),
                blurRadius: 6,
                offset: const Offset(0, 2))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                  top: Radius.circular(isDesktop ? 14 : 10)),
              child: Stack(
                children: [
                  Image.asset(d.imageAsset,
                      width: cardW,
                      height: imgH,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                          width: cardW,
                          height: imgH,
                          color: d.color.withOpacity(0.12),
                          child: Icon(Icons.landscape_rounded,
                              color: d.color,
                              size: isDesktop ? 36 : 24))),
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: Container(
                      height: isDesktop ? 40 : 28,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black54],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 7, right: 7,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: isDesktop ? 7 : 4,
                          vertical: isDesktop ? 3 : 2),
                      decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(5)),
                      child: Text('${d.count}×',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: isDesktop ? 11 : 8,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(isDesktop ? 10 : 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(d.name,
                      style: TextStyle(
                          fontSize: isDesktop ? 13 : 9,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF0F172A)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Row(children: [
                    Icon(Icons.location_on_rounded,
                        size: isDesktop ? 12 : 8, color: d.color),
                    const SizedBox(width: 2),
                    Expanded(
                        child: Text(d.location,
                            style: TextStyle(
                                fontSize: isDesktop ? 11 : 8,
                                color: d.color),
                            overflow: TextOverflow.ellipsis)),
                  ]),
                  SizedBox(height: isDesktop ? 8 : 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: d.count / 2,
                      minHeight: isDesktop ? 5 : 3,
                      backgroundColor: d.color.withOpacity(0.12),
                      valueColor: AlwaysStoppedAnimation<Color>(d.color),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDestDetail(_DestStat dest) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 36, height: 4,
              decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(2)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(dest.imageAsset,
                        height: 150, width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                            height: 150,
                            color: dest.color.withOpacity(0.1),
                            child: Icon(Icons.landscape_rounded,
                                color: dest.color, size: 40))),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(
                      child: Text(dest.name,
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A))),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                          color: dest.color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8)),
                      child: Text('${dest.count} booking',
                          style: TextStyle(
                              color: dest.color,
                              fontSize: 11,
                              fontWeight: FontWeight.w700)),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  Row(children: [
                    Icon(Icons.location_on_rounded,
                        size: 12, color: dest.color),
                    const SizedBox(width: 3),
                    Text(dest.location,
                        style: TextStyle(
                            fontSize: 11, color: dest.color)),
                  ]),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: dest.count / 2, minHeight: 6,
                      backgroundColor: dest.color.withOpacity(0.12),
                      valueColor:
                          AlwaysStoppedAnimation<Color>(dest.color),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${((dest.count / 2) * 100).toStringAsFixed(0)}% dari destinasi terpopuler',
                    style: TextStyle(
                        fontSize: 10,
                        color: dest.color.withOpacity(0.8)),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: dest.color,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding:
                            const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Tutup',
                          style:
                              TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Booking Terbaru ─────────────────────────────────────────
  Widget _buildRecentBookings(BuildContext context) {
    final isDesktop = _isDesktop(context);
    final allBookings = _service.bookings;
    final shown =
        _showAllBookings ? allBookings : allBookings.take(6).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Booking Terbaru',
                style: TextStyle(
                    color: const Color(0xFF0F172A),
                    fontSize: isDesktop ? 18 : 12,
                    fontWeight: FontWeight.bold)),
            const Spacer(),
            GestureDetector(
              onTap: () =>
                  setState(() => _showAllBookings = !_showAllBookings),
              child: Text(
                _showAllBookings ? 'Sembunyikan ↑' : 'Lihat semua →',
                style: TextStyle(
                    color: const Color(0xFF2563EB),
                    fontSize: isDesktop ? 13 : 10,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        SizedBox(height: isDesktop ? 12 : 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(isDesktop ? 16 : 12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2))
            ],
          ),
          child: Column(
            children: [
              _tableHeader(isDesktop),
              ...shown.asMap().entries.map((e) => _BookingRow(
                    booking: e.value,
                    service: _service,
                    isLast: e.key == shown.length - 1,
                    isDesktop: isDesktop,
                  )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tableHeader(bool isDesktop) {
    final style = TextStyle(
        fontSize: isDesktop ? 12 : 8,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF94A3B8),
        letterSpacing: 0.5);
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 20 : 10,
          vertical: isDesktop ? 14 : 7),
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFC),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text('PENGGUNA', style: style)),
          Expanded(flex: 3, child: Text('DESTINASI', style: style)),
          Expanded(
              flex: 2,
              child: Text('STATUS',
                  textAlign: TextAlign.right, style: style)),
        ],
      ),
    );
  }
}

// ── Booking Row ──────────────────────────────────────────────
class _BookingRow extends StatelessWidget {
  final BookingModel booking;
  final BookingService service;
  final bool isLast;
  final bool isDesktop;

  const _BookingRow({
    required this.booking,
    required this.service,
    required this.isLast,
    this.isDesktop = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = service.statusColor(booking.status);
    final bg    = service.statusBg(booking.status);

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 20 : 10,
          vertical: isDesktop ? 14 : 8),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(
                bottom: BorderSide(color: Color(0xFFF1F5F9))),
        borderRadius: isLast
            ? const BorderRadius.vertical(bottom: Radius.circular(16))
            : null,
      ),
      child: Row(
        children: [
          // Pengguna
          Expanded(
            flex: 3,
            child: Row(children: [
              Container(
                width: isDesktop ? 34 : 22,
                height: isDesktop ? 34 : 22,
                decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    shape: BoxShape.circle),
                child: Center(
                  child: Text(
                    booking.user.isNotEmpty ? booking.user[0] : '?',
                    style: TextStyle(
                        fontSize: isDesktop ? 13 : 9,
                        fontWeight: FontWeight.bold,
                        color: color),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(booking.user,
                    style: TextStyle(
                        fontSize: isDesktop ? 14 : 9,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E293B)),
                    overflow: TextOverflow.ellipsis),
              ),
            ]),
          ),
          // Destinasi
          Expanded(
            flex: 3,
            child: Text(booking.destination,
                style: TextStyle(
                    fontSize: isDesktop ? 13 : 8,
                    color: const Color(0xFF64748B)),
                overflow: TextOverflow.ellipsis),
          ),
          // Status
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 10 : 5,
                    vertical: isDesktop ? 4 : 2),
                decoration: BoxDecoration(
                    color: bg,
                    borderRadius:
                        BorderRadius.circular(isDesktop ? 8 : 4)),
                child: Text(booking.status,
                    style: TextStyle(
                        color: color,
                        fontSize: isDesktop ? 12 : 7,
                        fontWeight: FontWeight.w700),
                    textAlign: TextAlign.center),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Models ───────────────────────────────────────────────────
class _StatData {
  final String label, value, sub;
  final IconData icon;
  final Color color, bg;
  const _StatData({
    required this.label,
    required this.value,
    required this.sub,
    required this.icon,
    required this.color,
    required this.bg,
  });
}

class _DestStat {
  final String name, location, imageAsset;
  final int count;
  final Color color;
  const _DestStat({
    required this.name,
    required this.location,
    required this.imageAsset,
    required this.count,
    required this.color,
  });
}