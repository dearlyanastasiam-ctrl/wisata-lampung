import 'package:flutter/material.dart';
import 'admindashboard.dart';
import 'admindestinasi.dart';
import 'adminbooking.dart';
import 'adminusers.dart';
import 'login.dart';
import 'bookingservice.dart';

// Lebar layar di bawah ini → tampilan mobile (bottom nav)
const double kMobileBreakpoint   = 600.0;
// Lebar layar di bawah ini → sidebar ikon saja (tanpa label)
const double kAdminSidebarFull   = 900.0;

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});
  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _selectedIndex = 0;
  final _service = BookingService();

  final List<_NavItem> _navItems = [
    _NavItem(Icons.grid_view_rounded,    Icons.grid_view_outlined,    'Dasbor'),
    _NavItem(Icons.explore_rounded,      Icons.explore_outlined,      'Destinasi'),
    _NavItem(Icons.receipt_long_rounded, Icons.receipt_long_outlined, 'Booking'),
    _NavItem(Icons.group_rounded,        Icons.group_outlined,        'Pengguna'),
  ];

  static const List<Widget> _pages = [
    AdminDashboardScreen(),
    AdminDestinasiScreen(),
    AdminBookingScreen(),
    AdminUsersScreen(),
  ];

  void _logout() {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52, height: 52,
                decoration: const BoxDecoration(
                    color: Color(0xFFFEE2E2), shape: BoxShape.circle),
                child: const Icon(Icons.logout_rounded,
                    color: Color(0xFFDC2626), size: 26),
              ),
              const SizedBox(height: 14),
              const Text('Keluar dari Panel Admin?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A))),
              const SizedBox(height: 6),
              const Text('Sesi admin Anda akan berakhir.',
                  style: TextStyle(fontSize: 13, color: Color(0xFF94A3B8))),
              const SizedBox(height: 20),
              Row(children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Batal',
                        style: TextStyle(
                            color: Color(0xFF475569),
                            fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const LoginScreen()),
                          (_) => false);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDC2626),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Keluar',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mq      = MediaQuery.of(context);
    final screenW = mq.size.width;

    // ── Mobile: lebar < 600px → pakai BottomNavigationBar ──
    if (screenW < kMobileBreakpoint) {
      return _buildMobileLayout(mq);
    }

    // ── Desktop/Tablet: pakai Sidebar ──
    return _buildDesktopLayout(mq, screenW);
  }

  // ─────────────────────────────────────────────────────────────
  // MOBILE LAYOUT  (< 600px)
  // ─────────────────────────────────────────────────────────────
  Widget _buildMobileLayout(MediaQueryData mq) {
    return ListenableBuilder(
      listenable: _service,
      builder: (context, _) {
        final pendingCount = _service.menungguCount;

        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          // ── AppBar tipis dengan judul halaman ──
          appBar: AppBar(
            backgroundColor: const Color(0xFF0C4A6E),
            elevation: 0,
            title: Row(children: [
              Container(
                width: 28, height: 28,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white.withOpacity(0.25)),
                ),
                child: const Icon(Icons.explore_rounded,
                    color: Colors.white, size: 16),
              ),
              const SizedBox(width: 8),
              Text(
                _navItems[_selectedIndex].label,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              ),
            ]),
            actions: [
              IconButton(
                onPressed: _logout,
                icon: Icon(Icons.logout_rounded,
                    color: Colors.white.withOpacity(0.8), size: 20),
                tooltip: 'Keluar',
              ),
            ],
          ),

          // ── Konten ──
          body: _pages[_selectedIndex],

          // ── Bottom Navigation Bar ──
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                  top: BorderSide(color: const Color(0xFFE2E8F0))),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              child: SizedBox(
                height: 60,
                child: Row(
                  children: List.generate(_navItems.length, (i) {
                    final item    = _navItems[i];
                    final active  = i == _selectedIndex;
                    final showBadge = i == 2 && pendingCount > 0;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedIndex = i),
                        behavior: HitTestBehavior.opaque,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 180),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: active
                                          ? const Color(0xFF0C4A6E)
                                              .withOpacity(0.1)
                                          : Colors.transparent,
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                    child: Icon(
                                      active ? item.iconFilled : item.icon,
                                      color: active
                                          ? const Color(0xFF0C4A6E)
                                          : const Color(0xFF94A3B8),
                                      size: 22,
                                    ),
                                  ),
                                  if (showBadge)
                                    Positioned(
                                      top: -2, right: 4,
                                      child: Container(
                                        width: 14, height: 14,
                                        decoration: const BoxDecoration(
                                            color: Color(0xFFFBBF24),
                                            shape: BoxShape.circle),
                                        child: Center(
                                          child: Text(
                                            '$pendingCount',
                                            style: const TextStyle(
                                                color: Color(0xFF78350F),
                                                fontSize: 8,
                                                fontWeight:
                                                    FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.label,
                                style: TextStyle(
                                  color: active
                                      ? const Color(0xFF0C4A6E)
                                      : const Color(0xFF94A3B8),
                                  fontSize: 10,
                                  fontWeight: active
                                      ? FontWeight.w700
                                      : FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────────────────────
  // DESKTOP LAYOUT  (≥ 600px)  — sama persis seperti sebelumnya
  // ─────────────────────────────────────────────────────────────
  Widget _buildDesktopLayout(MediaQueryData mq, double screenW) {
    final showLabels = screenW >= kAdminSidebarFull;
    final sidebarW   = showLabels ? 200.0 : 64.0;

    return Scaffold(
      backgroundColor: const Color(0xFF0C4A6E),
      body: Row(
        children: [
          _buildSidebar(mq.padding.top, mq.padding.bottom,
              sidebarW, showLabels),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft:    Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
              child: MediaQuery(
                data: mq.copyWith(
                  size: Size(screenW - sidebarW, mq.size.height),
                  padding: mq.padding.copyWith(left: 0),
                ),
                child: Container(
                  color: const Color(0xFFF8FAFC),
                  child: _pages[_selectedIndex],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // SIDEBAR  (dipakai hanya di desktop)
  // ─────────────────────────────────────────────────────────────
  Widget _buildSidebar(double topPad, double bottomPad,
      double sidebarW, bool showLabels) {
    return ListenableBuilder(
      listenable: _service,
      builder: (context, _) {
        return SizedBox(
          width: sidebarW,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end:   Alignment.bottomCenter,
                colors: [Color(0xFF0C4A6E), Color(0xFF075985)],
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(top: topPad, bottom: bottomPad),
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  // ── Logo / Brand ──────────────────────────
                  showLabels
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(children: [
                            Container(
                              width: 36, height: 36,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.25)),
                              ),
                              child: const Icon(Icons.explore_rounded,
                                  color: Colors.white, size: 20),
                            ),
                            const SizedBox(width: 10),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Admin',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: -0.2)),
                                Text('Panel',
                                    style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 10,
                                        letterSpacing: 1.2)),
                              ],
                            ),
                          ]),
                        )
                      : Center(
                          child: Container(
                            width: 36, height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.25)),
                            ),
                            child: const Icon(Icons.explore_rounded,
                                color: Colors.white, size: 20),
                          ),
                        ),

                  const SizedBox(height: 14),
                  Container(
                    height: 1,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    color: Colors.white.withOpacity(0.12),
                  ),
                  const SizedBox(height: 10),

                  // ── Nav items ─────────────────────────────
                  Expanded(
                    child: ListView.builder(
                      itemCount: _navItems.length,
                      padding: EdgeInsets.symmetric(
                          horizontal: showLabels ? 10 : 8),
                      itemBuilder: (_, i) {
                        final item      = _navItems[i];
                        final active    = i == _selectedIndex;
                        final showBadge =
                            i == 2 && _service.menungguCount > 0;

                        return Tooltip(
                          message: showLabels ? '' : item.label,
                          preferBelow: false,
                          waitDuration: const Duration(milliseconds: 300),
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _selectedIndex = i),
                            child: Stack(
                              children: [
                                AnimatedContainer(
                                  duration:
                                      const Duration(milliseconds: 180),
                                  curve: Curves.easeOut,
                                  margin: const EdgeInsets.symmetric(
                                      vertical: 3),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 11,
                                    horizontal: showLabels ? 12 : 0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? Colors.white.withOpacity(0.18)
                                        : Colors.transparent,
                                    borderRadius:
                                        BorderRadius.circular(10),
                                    border: active
                                        ? Border.all(
                                            color: Colors.white
                                                .withOpacity(0.3))
                                        : null,
                                  ),
                                  child: showLabels
                                      ? Row(children: [
                                          Icon(
                                            active
                                                ? item.iconFilled
                                                : item.icon,
                                            color: active
                                                ? Colors.white
                                                : Colors.white
                                                    .withOpacity(0.5),
                                            size: 20,
                                          ),
                                          const SizedBox(width: 12),
                                          Text(item.label,
                                              style: TextStyle(
                                                color: active
                                                    ? Colors.white
                                                    : Colors.white
                                                        .withOpacity(0.6),
                                                fontSize: 13,
                                                fontWeight: active
                                                    ? FontWeight.w600
                                                    : FontWeight.normal,
                                              )),
                                        ])
                                      : Center(
                                          child: Icon(
                                            active
                                                ? item.iconFilled
                                                : item.icon,
                                            color: active
                                                ? Colors.white
                                                : Colors.white
                                                    .withOpacity(0.5),
                                            size: 22,
                                          ),
                                        ),
                                ),
                                if (showBadge)
                                  Positioned(
                                    right: showLabels ? 8 : 4,
                                    top: 4,
                                    child: Container(
                                      width: 16, height: 16,
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFFBBF24),
                                          shape: BoxShape.circle),
                                      child: Center(
                                        child: Text(
                                          '${_service.menungguCount}',
                                          style: const TextStyle(
                                              color: Color(0xFF78350F),
                                              fontSize: 8,
                                              fontWeight:
                                                  FontWeight.bold),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // ── Logout ────────────────────────────────
                  Container(
                    height: 1,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    color: Colors.white.withOpacity(0.12),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 16,
                      left: showLabels ? 10 : 8,
                      right: showLabels ? 10 : 8,
                    ),
                    child: Tooltip(
                      message: showLabels ? '' : 'Keluar',
                      child: GestureDetector(
                        onTap: _logout,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 11,
                            horizontal: showLabels ? 12 : 0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.07),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.12)),
                          ),
                          child: showLabels
                              ? Row(children: [
                                  Icon(Icons.logout_rounded,
                                      color:
                                          Colors.white.withOpacity(0.6),
                                      size: 20),
                                  const SizedBox(width: 12),
                                  Text('Keluar',
                                      style: TextStyle(
                                          color: Colors.white
                                              .withOpacity(0.6),
                                          fontSize: 13)),
                                ])
                              : Center(
                                  child: Icon(Icons.logout_rounded,
                                      color:
                                          Colors.white.withOpacity(0.6),
                                      size: 22),
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData iconFilled;
  final String   label;
  const _NavItem(this.icon, this.iconFilled, this.label);
}