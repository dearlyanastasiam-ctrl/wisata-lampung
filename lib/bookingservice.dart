import 'package:flutter/material.dart';

// ─── Model Booking ────────────────────────────────────────────────────────────
class BookingModel {
  final String id;
  final String kodeTrip;
  final String user;
  final String destination;
  final String date;
  final int persons;
  final int total;
  String status; // 'Menunggu' | 'Dikonfirmasi' | 'Selesai' | 'Dibatalkan'
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.kodeTrip,
    required this.user,
    required this.destination,
    required this.date,
    required this.persons,
    required this.total,
    required this.status,
    required this.createdAt,
  });
}

// ─── Model Notifikasi ─────────────────────────────────────────────────────────
class NotifModel {
  final String id;
  final String title;
  final String body;
  final String type; // 'konfirmasi' | 'selesai' | 'batal' | 'reminder'
  final DateTime time;
  bool isRead;

  NotifModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.time,
    this.isRead = false,
  });
}

// ─── Booking Service (Singleton + ChangeNotifier = Real-Time) ─────────────────
class BookingService extends ChangeNotifier {
  static final BookingService _instance = BookingService._internal();
  factory BookingService() => _instance;
  BookingService._internal();

  final List<BookingModel> _bookings = [
    BookingModel(
      id: 'BK-001',
      kodeTrip: 'TRIP-ABC123',
      user: 'Andi Saputra',
      destination: 'Pantai Gigi Hiu',
      date: '10 Mei 2026',
      persons: 2,
      total: 30000,
      status: 'Dikonfirmasi',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    BookingModel(
      id: 'BK-002',
      kodeTrip: 'TRIP-DEF456',
      user: 'Dewi Rahayu',
      destination: 'Gunung Pesagi',
      date: '12 Mei 2026',
      persons: 3,
      total: 75000,
      status: 'Menunggu',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    BookingModel(
      id: 'BK-003',
      kodeTrip: 'TRIP-GHI789',
      user: 'Budi Santoso',
      destination: 'Pantai Minang Rua',
      date: '15 Mei 2026',
      persons: 4,
      total: 40000,
      status: 'Menunggu',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    BookingModel(
      id: 'BK-004',
      kodeTrip: 'TRIP-JKL012',
      user: 'Sari Indah',
      destination: 'Way Kambas',
      date: '18 Mei 2026',
      persons: 2,
      total: 50000,
      status: 'Dibatalkan',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    BookingModel(
      id: 'BK-005',
      kodeTrip: 'TRIP-MNO345',
      user: 'Rizky Pratama',
      destination: 'Danau Ranau',
      date: '20 Mei 2026',
      persons: 5,
      total: 100000,
      status: 'Selesai',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    BookingModel(
      id: 'BK-006',
      kodeTrip: 'TRIP-PQR678',
      user: 'Maya Putri',
      destination: 'Pantai Pasir Putih',
      date: '22 Mei 2026',
      persons: 3,
      total: 36000,
      status: 'Dikonfirmasi',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    BookingModel(
      id: 'BK-007',
      kodeTrip: 'TRIP-STU901',
      user: 'Hendra Wijaya',
      destination: 'Gunung Seminung',
      date: '25 Mei 2026',
      persons: 6,
      total: 120000,
      status: 'Selesai',
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
    BookingModel(
      id: 'BK-008',
      kodeTrip: 'TRIP-VWX234',
      user: 'Lestari Ningrum',
      destination: 'Pantai Gigi Hiu',
      date: '28 Mei 2026',
      persons: 2,
      total: 30000,
      status: 'Menunggu',
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
    BookingModel(
      id: 'BK-009',
      kodeTrip: 'TRIP-YZA567',
      user: 'Doni Kurniawan',
      destination: 'Gunung Rajabasa',
      date: '1 Jun 2026',
      persons: 4,
      total: 80000,
      status: 'Dikonfirmasi',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    BookingModel(
      id: 'BK-010',
      kodeTrip: 'TRIP-BCD890',
      user: 'Fitria Handayani',
      destination: 'Pantai Minang Rua',
      date: '3 Jun 2026',
      persons: 5,
      total: 50000,
      status: 'Selesai',
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
    BookingModel(
      id: 'BK-011',
      kodeTrip: 'TRIP-EFG123',
      user: 'Bagas Saputro',
      destination: 'Danau Ranau',
      date: '5 Jun 2026',
      persons: 3,
      total: 60000,
      status: 'Dibatalkan',
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
    BookingModel(
      id: 'BK-012',
      kodeTrip: 'TRIP-HIJ456',
      user: 'Nia Ramadhani',
      destination: 'Way Kambas',
      date: '8 Jun 2026',
      persons: 2,
      total: 50000,
      status: 'Menunggu',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    BookingModel(
      id: 'BK-013',
      kodeTrip: 'TRIP-KLM789',
      user: 'Andi Saputra',
      destination: 'Gunung Pesagi',
      date: '10 Jun 2026',
      persons: 4,
      total: 80000,
      status: 'Dikonfirmasi',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  final List<NotifModel> _notifikasi = [
    NotifModel(
      id: 'N-001',
      title: '✅ Booking Dikonfirmasi',
      body: 'Booking ke Pantai Gigi Hiu (TRIP-ABC123) telah dikonfirmasi admin. Sampai jumpa 10 Mei!',
      type: 'konfirmasi',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: true,
    ),
    NotifModel(
      id: 'N-002',
      title: '🏁 Kunjungan Selesai',
      body: 'Terima kasih sudah mengunjungi Danau Ranau! Jangan lupa kasih rating ya.',
      type: 'selesai',
      time: DateTime.now().subtract(const Duration(days: 1)),
      isRead: false,
    ),
  ];

  List<BookingModel> get bookings => List.unmodifiable(_bookings);
  List<NotifModel> get notifikasi => List.unmodifiable(_notifikasi);
  int get unreadCount => _notifikasi.where((n) => !n.isRead).length;

  // ── Stats real-time ──
  int get totalBookings => _bookings.length;
  int get menungguCount => _bookings.where((b) => b.status == 'Menunggu').length;
  int get dikonfirmasiCount => _bookings.where((b) => b.status == 'Dikonfirmasi').length;
  int get selesaiCount => _bookings.where((b) => b.status == 'Selesai').length;
  int get dibatalkanCount => _bookings.where((b) => b.status == 'Dibatalkan').length;

  // ── Tambah booking baru ──
  void addBooking({
    required String kodeTrip,
    required String user,
    required String destination,
    required String date,
    required int persons,
    required int total,
  }) {
    final id = 'BK-${(_bookings.length + 1).toString().padLeft(3, '0')}';
    _bookings.insert(
      0,
      BookingModel(
        id: id,
        kodeTrip: kodeTrip,
        user: user,
        destination: destination,
        date: date,
        persons: persons,
        total: total,
        status: 'Menunggu',
        createdAt: DateTime.now(),
      ),
    );

    _addNotif(
      title: '⏳ Booking Menunggu Konfirmasi',
      body: 'Booking ke $destination ($kodeTrip) sedang menunggu konfirmasi dari admin.',
      type: 'menunggu',
    );

    notifyListeners();
  }

  // ── Admin update status booking (real-time) ──
  void updateStatus(String bookingId, String newStatus) {
    final idx = _bookings.indexWhere((b) => b.id == bookingId);
    if (idx == -1) return;

    final booking = _bookings[idx];
    booking.status = newStatus;

    if (newStatus == 'Dikonfirmasi') {
      _addNotif(
        title: '✅ Booking Dikonfirmasi!',
        body: 'Hore! Booking ke ${booking.destination} (${booking.kodeTrip}) sudah dikonfirmasi admin. Sampai jumpa ${booking.date}!',
        type: 'konfirmasi',
      );
    } else if (newStatus == 'Selesai') {
      _addNotif(
        title: '🏁 Kunjungan Selesai',
        body: 'Terima kasih sudah mengunjungi ${booking.destination}! Semoga menyenangkan 😊',
        type: 'selesai',
      );
    } else if (newStatus == 'Dibatalkan') {
      _addNotif(
        title: '❌ Booking Dibatalkan',
        body: 'Booking ke ${booking.destination} (${booking.kodeTrip}) telah dibatalkan.',
        type: 'batal',
      );
    }

    notifyListeners();
  }

  // ── Notifikasi ──
  void markAllRead() {
    for (final n in _notifikasi) {
      n.isRead = true;
    }
    notifyListeners();
  }

  void markRead(String notifId) {
    final idx = _notifikasi.indexWhere((n) => n.id == notifId);
    if (idx != -1) _notifikasi[idx].isRead = true;
    notifyListeners();
  }

  void _addNotif({
    required String title,
    required String body,
    required String type,
  }) {
    final id = 'N-${(_notifikasi.length + 1).toString().padLeft(3, '0')}';
    _notifikasi.insert(
      0,
      NotifModel(
        id: id,
        title: title,
        body: body,
        type: type,
        time: DateTime.now(),
      ),
    );
  }

  // ── Helpers ──
  String timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return 'Baru saja';
    if (diff.inMinutes < 60) return '${diff.inMinutes} menit lalu';
    if (diff.inHours < 24) return '${diff.inHours} jam lalu';
    return '${diff.inDays} hari lalu';
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Dikonfirmasi':
        return const Color(0xFF16A34A);
      case 'Menunggu':
        return const Color(0xFFD97706);
      case 'Selesai':
        return const Color(0xFF2563EB);
      case 'Dibatalkan':
        return const Color(0xFFDC2626);
      default:
        return Colors.grey;
    }
  }

  Color statusBg(String status) {
    switch (status) {
      case 'Dikonfirmasi':
        return const Color(0xFFDCFCE7);
      case 'Menunggu':
        return const Color(0xFFFEF3C7);
      case 'Selesai':
        return const Color(0xFFDBEAFE);
      case 'Dibatalkan':
        return const Color(0xFFFEE2E2);
      default:
        return Colors.grey.shade100;
    }
  }

  IconData statusIcon(String status) {
    switch (status) {
      case 'Dikonfirmasi':
        return Icons.check_circle_rounded;
      case 'Menunggu':
        return Icons.hourglass_top_rounded;
      case 'Selesai':
        return Icons.flag_rounded;
      case 'Dibatalkan':
        return Icons.cancel_rounded;
      default:
        return Icons.info_rounded;
    }
  }

  String formatRupiah(int amount) {
    return amount.toString().replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');
  }
}