import 'package:flutter/material.dart';
import 'bookingservice.dart';

class AdminBookingScreen extends StatefulWidget {
  const AdminBookingScreen({super.key});

  @override
  State<AdminBookingScreen> createState() => _AdminBookingScreenState();
}

class _AdminBookingScreenState extends State<AdminBookingScreen> {
  final _service = BookingService();
  String _filterStatus = 'Semua';
  final _statusList = ['Semua', 'Menunggu', 'Dikonfirmasi', 'Selesai', 'Dibatalkan'];

  void _updateStatus(String id, String newStatus) {
    _service.updateStatus(id, newStatus);
    final color = _service.statusColor(newStatus);
    String msg = '';
    if (newStatus == 'Dikonfirmasi') msg = '✅ Booking $id dikonfirmasi';
    if (newStatus == 'Selesai')      msg = '🏁 Booking $id selesai';
    if (newStatus == 'Dibatalkan')   msg = '❌ Booking $id dibatalkan';

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w500)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 3),
    ));
  }

  void _showDetail(BookingModel b) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: _service.statusBg(b.status),
                    borderRadius: BorderRadius.circular(10)),
                child: Icon(_service.statusIcon(b.status),
                    color: _service.statusColor(b.status), size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(b.id,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                  Text(b.kodeTrip,
                      style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
                ]),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: _service.statusBg(b.status),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: _service.statusColor(b.status).withOpacity(0.3))),
                child: Text(b.status,
                    style: TextStyle(
                        color: _service.statusColor(b.status),
                        fontSize: 11,
                        fontWeight: FontWeight.bold)),
              ),
            ]),
            const Divider(height: 20, color: Color(0xFFE2E8F0)),
            _infoRow(Icons.person_rounded, 'Pemesan', b.user),
            const SizedBox(height: 10),
            _infoRow(Icons.place_rounded, 'Destinasi', b.destination),
            const SizedBox(height: 10),
            _infoRow(Icons.calendar_month_rounded, 'Tanggal', b.date),
            const SizedBox(height: 10),
            _infoRow(Icons.group_rounded, 'Jumlah', '${b.persons} orang'),
            const SizedBox(height: 10),
            _infoRow(Icons.payments_rounded, 'Total', 'Rp ${_service.formatRupiah(b.total)}'),
            const Divider(height: 20, color: Color(0xFFE2E8F0)),
            if (b.status == 'Menunggu') ...[
              Row(children: [
                Expanded(child: _actionBtn(label: 'Konfirmasi', icon: Icons.check_circle_rounded,
                    color: const Color(0xFF16A34A), bg: const Color(0xFFDCFCE7),
                    onTap: () { Navigator.pop(context); _updateStatus(b.id, 'Dikonfirmasi'); })),
                const SizedBox(width: 10),
                Expanded(child: _actionBtn(label: 'Batalkan', icon: Icons.cancel_rounded,
                    color: const Color(0xFFDC2626), bg: const Color(0xFFFEE2E2),
                    onTap: () { Navigator.pop(context); _updateStatus(b.id, 'Dibatalkan'); })),
              ]),
            ] else if (b.status == 'Dikonfirmasi') ...[
              SizedBox(width: double.infinity,
                  child: _actionBtn(label: 'Tandai Selesai', icon: Icons.flag_rounded,
                      color: const Color(0xFF2563EB), bg: const Color(0xFFDBEAFE),
                      onTap: () { Navigator.pop(context); _updateStatus(b.id, 'Selesai'); })),
            ] else ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10)),
                child: Center(child: Text(
                    b.status == 'Selesai' ? '✅ Kunjungan sudah selesai' : '❌ Booking sudah dibatalkan',
                    style: TextStyle(color: _service.statusColor(b.status),
                        fontWeight: FontWeight.w600, fontSize: 12))),
              ),
            ],
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(children: [
      Container(width: 28, height: 28,
          decoration: BoxDecoration(color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(7)),
          child: Icon(icon, size: 13, color: const Color(0xFF94A3B8))),
      const SizedBox(width: 8),
      Text('$label: ', style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8),
          fontWeight: FontWeight.w500)),
      Expanded(child: Text(value,
          style: const TextStyle(fontSize: 12, color: Color(0xFF1E293B),
              fontWeight: FontWeight.w600),
          overflow: TextOverflow.ellipsis)),
    ]);
  }

  Widget _actionBtn({required String label, required IconData icon,
      required Color color, required Color bg, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.3))),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _service,
      builder: (context, _) {
        final allBookings = _service.bookings;
        final list = _filterStatus == 'Semua'
            ? allBookings
            : allBookings.where((b) => b.status == _filterStatus).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Container(
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
              color: Colors.white,
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Expanded(
                        child: Text('Manajemen Booking',
                            style: TextStyle(color: Color(0xFF0F172A), fontSize: 16,
                                fontWeight: FontWeight.bold, letterSpacing: -0.5),
                            overflow: TextOverflow.ellipsis),
                      ),
                      Text('${allBookings.length} transaksi',
                          style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11)),
                    ]),
                    const SizedBox(height: 8),

                    // Summary chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(children: [
                        _summaryChip('${_service.menungguCount} Menunggu',
                            const Color(0xFFD97706), const Color(0xFFFEF3C7)),
                        const SizedBox(width: 6),
                        _summaryChip('${_service.dikonfirmasiCount} Dikonfirmasi',
                            const Color(0xFF16A34A), const Color(0xFFDCFCE7)),
                        const SizedBox(width: 6),
                        _summaryChip('${_service.selesaiCount} Selesai',
                            const Color(0xFF2563EB), const Color(0xFFDBEAFE)),
                        const SizedBox(width: 6),
                        _summaryChip('${_service.dibatalkanCount} Batal',
                            const Color(0xFFDC2626), const Color(0xFFFEE2E2)),
                      ]),
                    ),
                    const SizedBox(height: 8),

                    // Filter pills
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _statusList.map((s) {
                          final active = _filterStatus == s;
                          return Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: GestureDetector(
                              onTap: () => setState(() => _filterStatus = s),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                    color: active ? const Color(0xFF2563EB) : Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                        color: active ? const Color(0xFF2563EB) : const Color(0xFFE2E8F0))),
                                child: Text(s,
                                    style: TextStyle(
                                        color: active ? Colors.white : const Color(0xFF64748B),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Divider(height: 1, color: Color(0xFFE2E8F0)),

            // ── List ──
            Expanded(
              child: list.isEmpty
                  ? Center(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: const BoxDecoration(
                              color: Color(0xFFF1F5F9), shape: BoxShape.circle),
                          child: const Icon(Icons.receipt_long_outlined,
                              size: 36, color: Color(0xFFCBD5E1)),
                        ),
                        const SizedBox(height: 10),
                        const Text('Tidak ada booking',
                            style: TextStyle(color: Color(0xFF94A3B8),
                                fontWeight: FontWeight.w500, fontSize: 13)),
                      ]))
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
                      itemCount: list.length,
                      itemBuilder: (_, i) {
                        final b = list[i];
                        final statusColor = _service.statusColor(b.status);
                        final statusBg    = _service.statusBg(b.status);

                        return GestureDetector(
                          onTap: () => _showDetail(b),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                              boxShadow: [BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 6, offset: const Offset(0, 2))],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // ── Baris 1: icon + ID + kode + status ──
                                Row(children: [
                                  Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                        color: statusBg,
                                        borderRadius: BorderRadius.circular(7)),
                                    child: Icon(_service.statusIcon(b.status),
                                        color: statusColor, size: 12),
                                  ),
                                  const SizedBox(width: 7),
                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                      Text(b.id,
                                          style: const TextStyle(fontSize: 12,
                                              fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                                      Text(b.kodeTrip,
                                          style: const TextStyle(fontSize: 9, color: Color(0xFF94A3B8))),
                                    ]),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                    decoration: BoxDecoration(
                                        color: statusBg,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: statusColor.withOpacity(0.3))),
                                    child: Text(b.status,
                                        style: TextStyle(color: statusColor, fontSize: 9,
                                            fontWeight: FontWeight.bold)),
                                  ),
                                ]),

                                const SizedBox(height: 6),

                                // ── Baris 2: user | destinasi ──
                                Row(children: [
                                  Expanded(child: _miniInfo(Icons.person_rounded, b.user)),
                                  const SizedBox(width: 6),
                                  Expanded(flex: 2, child: _miniInfo(Icons.place_rounded, b.destination)),
                                ]),

                                const SizedBox(height: 3),

                                // ── Baris 3: tanggal | orang | harga ──
                                Row(children: [
                                  Expanded(child: _miniInfo(Icons.calendar_month_rounded, b.date)),
                                  const SizedBox(width: 6),
                                  _miniInfo(Icons.group_rounded, '${b.persons} orang'),
                                  const SizedBox(width: 8),
                                  Text('Rp ${_service.formatRupiah(b.total)}',
                                      style: const TextStyle(fontSize: 11,
                                          fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                                ]),

                                // ── Tombol aksi ──
                                if (b.status == 'Menunggu') ...[
                                  const SizedBox(height: 7),
                                  Row(children: [
                                    Expanded(
                                      child: _cardActionBtn(
                                        label: 'Konfirmasi',
                                        icon: Icons.check_circle_rounded,
                                        color: const Color(0xFF16A34A),
                                        bg: const Color(0xFFDCFCE7),
                                        onTap: () => _updateStatus(b.id, 'Dikonfirmasi'),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: _cardActionBtn(
                                        label: 'Batalkan',
                                        icon: Icons.cancel_rounded,
                                        color: const Color(0xFFDC2626),
                                        bg: const Color(0xFFFEE2E2),
                                        onTap: () => _updateStatus(b.id, 'Dibatalkan'),
                                      ),
                                    ),
                                  ]),
                                ] else if (b.status == 'Dikonfirmasi') ...[
                                  const SizedBox(height: 7),
                                  _cardActionBtn(
                                    label: 'Tandai Selesai',
                                    icon: Icons.flag_rounded,
                                    color: const Color(0xFF2563EB),
                                    bg: const Color(0xFFDBEAFE),
                                    onTap: () => _updateStatus(b.id, 'Selesai'),
                                    fullWidth: true,
                                  ),
                                ],
                              ],
                            ),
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

  Widget _cardActionBtn({
    required String label,
    required IconData icon,
    required Color color,
    required Color bg,
    required VoidCallback onTap,
    bool fullWidth = false,
  }) {
    final child = GestureDetector(
      onTap: onTap,
      child: Container(
        width: fullWidth ? double.infinity : null,
        padding: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(7)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: color, size: 11),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
    return child;
  }

  Widget _summaryChip(String label, Color color, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(7)),
      child: Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w700)),
    );
  }

  Widget _miniInfo(IconData icon, String label) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 10, color: const Color(0xFF94A3B8)),
      const SizedBox(width: 3),
      Flexible(
        child: Text(label,
            style: const TextStyle(fontSize: 10, color: Color(0xFF64748B)),
            overflow: TextOverflow.ellipsis),
      ),
    ]);
  }
}