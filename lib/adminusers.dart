import 'package:flutter/material.dart';
import 'bookingservice.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  final _service = BookingService();
  final _search = TextEditingController();
  String _query = '';

  final List<Map<String, dynamic>> _users = [
    {'id': 1, 'name': 'Andi Saputra', 'email': 'andi@gmail.com', 'joined': '1 Jan 2026', 'status': 'Aktif'},
    {'id': 2, 'name': 'Dewi Rahayu', 'email': 'dewi@gmail.com', 'joined': '15 Feb 2026', 'status': 'Aktif'},
    {'id': 3, 'name': 'Budi Santoso', 'email': 'budi@yahoo.com', 'joined': '2 Mar 2026', 'status': 'Aktif'},
    {'id': 4, 'name': 'Sari Indah', 'email': 'sari@gmail.com', 'joined': '10 Mar 2026', 'status': 'Nonaktif'},
    {'id': 5, 'name': 'Rizky Pratama', 'email': 'rizky@gmail.com', 'joined': '1 Apr 2026', 'status': 'Aktif'},
    {'id': 6, 'name': 'Maya Putri', 'email': 'maya@gmail.com', 'joined': '20 Apr 2026', 'status': 'Aktif'},
  ];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  int _bookingCountFor(String name) {
    return BookingService().bookings.where((b) => b.user == name).length;
  }

  List<Map<String, dynamic>> get _filtered => _users
      .where((u) =>
          u['name'].toString().toLowerCase().contains(_query.toLowerCase()) ||
          u['email'].toString().toLowerCase().contains(_query.toLowerCase()))
      .toList();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _service,
      builder: (context, _) {
        final filtered = _filtered;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pengguna Terdaftar',
                      style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.5),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${_users.length} pengguna terdaftar',
                      style: const TextStyle(
                          color: Color(0xFF94A3B8), fontSize: 12),
                    ),
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _statChip(
                            '${_users.where((u) => u['status'] == 'Aktif').length} Aktif',
                            const Color(0xFF16A34A),
                            const Color(0xFFDCFCE7)),
                        _statChip(
                            '${_users.where((u) => u['status'] == 'Nonaktif').length} Nonaktif',
                            const Color(0xFF64748B),
                            const Color(0xFFF1F5F9)),
                        _statChip(
                            '${_service.totalBookings} Total Booking',
                            const Color(0xFF2563EB),
                            const Color(0xFFDBEAFE)),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Search bar
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: TextField(
                        controller: _search,
                        onChanged: (v) => setState(() => _query = v),
                        style: const TextStyle(
                            color: Color(0xFF1E293B), fontSize: 14),
                        decoration: const InputDecoration(
                          hintText: 'Cari nama atau email...',
                          hintStyle: TextStyle(
                              color: Color(0xFFCBD5E1), fontSize: 14),
                          prefixIcon: Icon(Icons.search_rounded,
                              color: Color(0xFFCBD5E1), size: 20),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),

            const Divider(height: 1, color: Color(0xFFE2E8F0)),

            // ── List ──
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: const BoxDecoration(
                                color: Color(0xFFF1F5F9),
                                shape: BoxShape.circle),
                            child: const Icon(Icons.person_search_rounded,
                                size: 40, color: Color(0xFFCBD5E1)),
                          ),
                          const SizedBox(height: 12),
                          const Text('Pengguna tidak ditemukan',
                              style: TextStyle(
                                  color: Color(0xFF94A3B8),
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                      itemCount: filtered.length,
                      itemBuilder: (_, i) {
                        final u = filtered[i];
                        final isActive = u['status'] == 'Aktif';
                        final bookingCount = _bookingCountFor(u['name']);

                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2)),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Avatar
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF3B82F6),
                                      Color(0xFF06B6D4)
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Text(
                                    (u['name'] as String)[0].toUpperCase(),
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),

                              // ✅ Info user — Expanded ketat, tidak bisa mendorong badge
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      u['name'],
                                      style: const TextStyle(
                                          color: Color(0xFF1E293B),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      u['email'],
                                      style: const TextStyle(
                                          color: Color(0xFF94A3B8),
                                          fontSize: 11),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    const SizedBox(height: 4),
                                    // ✅ FIX: Wrap agar badge + tanggal tidak overflow
                                    Wrap(
                                      spacing: 4,
                                      runSpacing: 2,
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: bookingCount > 0
                                                ? const Color(0xFFDBEAFE)
                                                : const Color(0xFFF1F5F9),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                          ),
                                          child: Text(
                                            '$bookingCount booking',
                                            style: TextStyle(
                                              color: bookingCount > 0
                                                  ? const Color(0xFF2563EB)
                                                  : const Color(0xFF94A3B8),
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '· ${u['joined']}',
                                          style: const TextStyle(
                                              color: Color(0xFFCBD5E1),
                                              fontSize: 10),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),

                              // ✅ Status badge — ukuran tetap, tidak ikut shrink
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? const Color(0xFFDCFCE7)
                                      : const Color(0xFFF1F5F9),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  u['status'],
                                  style: TextStyle(
                                      color: isActive
                                          ? const Color(0xFF16A34A)
                                          : const Color(0xFF94A3B8),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _statChip(String label, Color color, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Text(label,
          style: TextStyle(
              color: color, fontSize: 11, fontWeight: FontWeight.w700)),
    );
  }
}