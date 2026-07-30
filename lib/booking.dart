import 'package:flutter/material.dart';
import 'dart:math';
import 'main.dart';
import 'bookingservice.dart';

class BookingScreen extends StatefulWidget {
  final Map data;
  const BookingScreen({super.key, required this.data});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? selectedDate;
  final namaController = TextEditingController();
  int jumlahOrang = 1;
  final _service = BookingService();
  bool _showSuccessDialog = false;
  String _kodeBooking = '';

  String generateKode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random r = Random();
    return "TRIP-" +
        List.generate(6, (_) => chars[r.nextInt(chars.length)]).join();
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppTheme.primary,
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: AppTheme.textDark,
            secondary: AppTheme.rose,
            onSecondary: Colors.white,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: AppTheme.primary),
          ),
          dialogBackgroundColor: Colors.white,
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  int getHarga() {
    var raw = widget.data["price"];
    if (raw == null) return 0;
    if (raw is int) return raw;
    return int.tryParse(raw.toString().replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
  }

  int getTotal() => getHarga() * jumlahOrang;

  String formatDate(DateTime d) {
    const months = [
      "Jan","Feb","Mar","Apr","Mei","Jun",
      "Jul","Agu","Sep","Okt","Nov","Des"
    ];
    return "${d.day} ${months[d.month - 1]} ${d.year}";
  }

  String formatRupiah(int value) {
    final str = value.toString();
    final buffer = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
      count++;
    }
    return 'Rp ${buffer.toString().split('').reversed.join()}';
  }

  void submit() {
    if (selectedDate == null) return _showSnack("Pilih tanggal kunjungan");
    if (namaController.text.isEmpty) return _showSnack("Isi nama pemesan");

    final kode = generateKode();

    _service.addBooking(
      kodeTrip: kode,
      user: namaController.text.trim(),
      destination: widget.data["title"] ?? "Destinasi",
      date: formatDate(selectedDate!),
      persons: jumlahOrang,
      total: getTotal(),
    );

    setState(() {
      _kodeBooking = kode;
      _showSuccessDialog = true;
    });
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: AppTheme.rose,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppTheme.background,
          body: SafeArea(
            child: Column(
              children: [
                // ── Header ──
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                        bottom: BorderSide(color: AppTheme.cardBorder)),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.cardBorder.withOpacity(0.5),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: AppTheme.primarySoft,
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(color: AppTheme.cardBorder),
                          ),
                          child: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: AppTheme.primary, size: 16),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text("Reservasi Trip",
                          style: TextStyle(
                              color: AppTheme.textDark,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // Destination card
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppTheme.primarySoft,
                                AppTheme.roseLight
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppTheme.cardBorder),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 46,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.primary.withOpacity(0.15),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    )
                                  ],
                                ),
                                child: const Icon(Icons.place_rounded,
                                    color: AppTheme.primary, size: 24),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.data["title"] ?? "",
                                      style: const TextStyle(
                                          color: AppTheme.textDark,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: const [
                                        Icon(Icons.info_outline_rounded,
                                            size: 11, color: AppTheme.rose),
                                        SizedBox(width: 4),
                                        Flexible(
                                          child: Text(
                                            "Reservasi gratis · Bayar di lokasi",
                                            style: TextStyle(
                                                color: AppTheme.textMid,
                                                fontSize: 11),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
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

                        const SizedBox(height: 12),

                        // Date picker
                        _buildCard(
                          icon: Icons.calendar_month_rounded,
                          iconColor: AppTheme.primary,
                          iconBg: AppTheme.primarySoft,
                          title: "Tanggal Kunjungan",
                          child: GestureDetector(
                            onTap: pickDate,
                            child: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    selectedDate == null
                                        ? "Pilih tanggal kunjungan"
                                        : formatDate(selectedDate!),
                                    style: TextStyle(
                                      color: selectedDate == null
                                          ? AppTheme.textMuted
                                          : AppTheme.textDark,
                                      fontSize: 14,
                                      fontWeight: selectedDate == null
                                          ? FontWeight.normal
                                          : FontWeight.w600,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primarySoft,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: AppTheme.primary
                                            .withOpacity(0.3)),
                                  ),
                                  child: const Text("Pilih",
                                      style: TextStyle(
                                          color: AppTheme.primary,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Nama pemesan
                        _buildCard(
                          icon: Icons.person_rounded,
                          iconColor: AppTheme.rose,
                          iconBg: AppTheme.roseLight,
                          title: "Nama Pemesan",
                          child: TextField(
                            controller: namaController,
                            style: const TextStyle(
                                color: AppTheme.textDark, fontSize: 14),
                            decoration: const InputDecoration(
                              hintText: "Masukkan nama lengkap",
                              hintStyle: TextStyle(
                                  color: AppTheme.textMuted, fontSize: 14),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Jumlah orang
                        _buildCard(
                          icon: Icons.group_rounded,
                          iconColor: AppTheme.primary,
                          iconBg: AppTheme.primarySoft,
                          title: "Jumlah Pengunjung",
                          child: Row(
                            children: [
                              Text(
                                "$jumlahOrang orang",
                                style: const TextStyle(
                                    color: AppTheme.textDark,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  _counterBtn(Icons.remove_rounded, () {
                                    if (jumlahOrang > 1)
                                      setState(() => jumlahOrang--);
                                  }),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    child: Text(
                                      "$jumlahOrang",
                                      style: const TextStyle(
                                          color: AppTheme.primary,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  _counterBtn(Icons.add_rounded,
                                      () => setState(() => jumlahOrang++)),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Estimasi biaya
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.cardBorder),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.cardBorder.withOpacity(0.5),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              )
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 34,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      color: AppTheme.goldLight,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(
                                        Icons.receipt_long_rounded,
                                        color: AppTheme.gold,
                                        size: 16),
                                  ),
                                  const SizedBox(width: 10),
                                  const Text("Estimasi Biaya",
                                      style: TextStyle(
                                          color: AppTheme.textMid,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${formatRupiah(getHarga())} × $jumlahOrang orang",
                                    style: const TextStyle(
                                        color: AppTheme.textMid, fontSize: 12),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Total: ${formatRupiah(getTotal())}",
                                    style: const TextStyle(
                                        color: AppTheme.textDark,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppTheme.roseLight,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: AppTheme.rose.withOpacity(0.2)),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.info_outline_rounded,
                                        color: AppTheme.rose, size: 13),
                                    SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        "Reservasi gratis, pembayaran dilakukan langsung di lokasi.",
                                        style: TextStyle(
                                            color: AppTheme.rose,
                                            fontSize: 11,
                                            height: 1.4),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Submit button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14)),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.check_circle_outline_rounded,
                                    size: 18),
                                SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    "Konfirmasi Reservasi",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ── Success Dialog ──
        if (_showSuccessDialog)
          Container(
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: ConstrainedBox(
                  // Biar tidak manjang di desktop
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Material(
                    color: Colors.transparent,
                    child: ConstrainedBox(
                      // FIX overflow: batasi tinggi dialog maksimal 85% tinggi layar
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.85,
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primary.withOpacity(0.12),
                              blurRadius: 30,
                              offset: const Offset(0, 10),
                            )
                          ],
                        ),
                        // FIX: hapus garis kuning + biar bisa di-scroll kalau kepanjangan
                        child: SingleChildScrollView(
                          child: DefaultTextStyle(
                            style: const TextStyle(decoration: TextDecoration.none),
                            child: Column(mainAxisSize: MainAxisSize.min, children: [

                              // Icon centang
                              Container(
                                width: 68, height: 68,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                      colors: [AppTheme.primary, AppTheme.rose],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight),
                                  shape: BoxShape.circle,
                                  boxShadow: [BoxShadow(
                                      color: AppTheme.primary.withOpacity(0.3),
                                      blurRadius: 16, offset: const Offset(0, 6))],
                                ),
                                child: const Icon(Icons.check_rounded,
                                    color: Colors.white, size: 34),
                              ),
                              const SizedBox(height: 16),

                              const Text("Reservasi Berhasil!",
                                  style: TextStyle(color: AppTheme.textDark,
                                      fontSize: 20, fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.none)),
                              const SizedBox(height: 8),
                              const Text(
                                "Booking kamu sedang menunggu konfirmasi admin.\nKamu akan dapat notifikasi setelah dikonfirmasi.",
                                textAlign: TextAlign.center,
                                style: TextStyle(color: AppTheme.textMuted,
                                    fontSize: 13, height: 1.5,
                                    decoration: TextDecoration.none),
                              ),
                              const SizedBox(height: 20),

                              // Struk grid
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppTheme.primarySoft,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: AppTheme.primary.withOpacity(0.2)),
                                ),
                                child: Column(children: [

                                  // Kode booking - versi tiket/barcode
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16, horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          color: AppTheme.primary.withOpacity(0.35),
                                          width: 1.4),
                                    ),
                                    child: Column(
                                      children: [
                                        const Text("KODE BOOKING",
                                            style: TextStyle(
                                                color: AppTheme.textMuted,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 2,
                                                decoration: TextDecoration.none)),
                                        const SizedBox(height: 8),

                                        // Barcode visual (garis-garis semu)
                                        SizedBox(
                                          height: 36,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: List.generate(
                                                _kodeBooking.length * 3, (i) {
                                              final charCode = _kodeBooking.isEmpty
                                                  ? 1
                                                  : _kodeBooking
                                                      .codeUnitAt(i % _kodeBooking.length);
                                              final isThick = (charCode + i) % 3 == 0;
                                              return Container(
                                                width: isThick ? 3 : 1.4,
                                                height: 36,
                                                margin: const EdgeInsets.symmetric(
                                                    horizontal: 1),
                                                color: AppTheme.textDark,
                                              );
                                            }),
                                          ),
                                        ),

                                        const SizedBox(height: 10),

                                        // Kode dalam teks besar, jelas, gampang dibaca
                                        Text(
                                          _kodeBooking,
                                          style: const TextStyle(
                                              color: AppTheme.primary,
                                              fontSize: 24,
                                              fontWeight: FontWeight.w900,
                                              letterSpacing: 3,
                                              fontFamily: 'monospace',
                                              decoration: TextDecoration.none),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 14),
                                  const Divider(height: 1, color: Color(0xFFD4E8F0)),
                                  const SizedBox(height: 14),

                                  // Grid baris 1: Destinasi | Tanggal
                                  Row(children: [
                                    Expanded(child: _strutItem(
                                        Icons.place_rounded, "Destinasi",
                                        widget.data["title"] ?? "-")),
                                    const SizedBox(width: 10),
                                    Expanded(child: _strutItem(
                                        Icons.calendar_month_rounded, "Tanggal",
                                        selectedDate != null
                                            ? formatDate(selectedDate!) : "-")),
                                  ]),
                                  const SizedBox(height: 10),

                                  // Grid baris 2: Pengunjung | Total
                                  Row(children: [
                                    Expanded(child: _strutItem(
                                        Icons.group_rounded, "Pengunjung",
                                        "$jumlahOrang orang")),
                                    const SizedBox(width: 10),
                                    Expanded(child: _strutItem(
                                        Icons.payments_rounded, "Total",
                                        formatRupiah(getTotal()))),
                                  ]),
                                ]),
                              ),

                              const SizedBox(height: 12),

                              // Status badge
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 9),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF4E0),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: const Color(0xFFC9A96E)
                                          .withOpacity(0.3)),
                                ),
                                child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                  Icon(Icons.hourglass_top_rounded,
                                      size: 14, color: Color(0xFFC9A96E)),
                                  SizedBox(width: 6),
                                  Text("Menunggu Konfirmasi Admin",
                                      style: TextStyle(
                                          color: Color(0xFFC9A96E),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none)),
                                ]),
                              ),

                              const SizedBox(height: 20),

                              // Tombol selesai
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    setState(() => _showSuccessDialog = false);
                                    Navigator.pop(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primary,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12)),
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 14),
                                  ),
                                  child: const Text("Selesai",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15,
                                          decoration: TextDecoration.none)),
                                ),
                              ),
                            ]),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ── Struk item grid ──────────────────────────────────────────
  Widget _strutItem(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, size: 12, color: AppTheme.primary),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: AppTheme.textMuted,
              fontSize: 10, fontWeight: FontWeight.w500,
              decoration: TextDecoration.none)),
        ]),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: AppTheme.textDark,
            fontSize: 13, fontWeight: FontWeight.w600,
            decoration: TextDecoration.none),
            overflow: TextOverflow.ellipsis, maxLines: 1),
      ]),
    );
  }

  Widget _buildCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.cardBorder),
        boxShadow: [
          BoxShadow(
            color: AppTheme.cardBorder.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                    color: iconBg, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: iconColor, size: 16),
              ),
              const SizedBox(width: 10),
              Text(title,
                  style: const TextStyle(
                      color: AppTheme.textMid,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 12),
          Padding(padding: const EdgeInsets.only(left: 2), child: child),
        ],
      ),
    );
  }

  Widget _counterBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppTheme.primarySoft,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppTheme.cardBorder),
        ),
        child: Icon(icon, color: AppTheme.primary, size: 15),
      ),
    );
  }
}