import 'package:flutter/material.dart';
import 'bookingservice.dart';
import 'main.dart';

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  final _service = BookingService();

  Color _notifBg(String type) {
    switch (type) {
      case 'konfirmasi':
        return const Color(0xFFDCEDE6);
      case 'selesai':
        return const Color(0xFFE1F2F8);
      case 'batal':
        return const Color(0xFFFFEEEE);
      default:
        return const Color(0xFFFFF4E0);
    }
  }

  Color _notifColor(String type) {
    switch (type) {
      case 'konfirmasi':
        return const Color(0xFF5A8A72);
      case 'selesai':
        return const Color(0xFF3A86A8);
      case 'batal':
        return Colors.redAccent;
      default:
        return const Color(0xFFC9A96E);
    }
  }

  IconData _notifIcon(String type) {
    switch (type) {
      case 'konfirmasi':
        return Icons.check_circle_rounded;
      case 'selesai':
        return Icons.flag_rounded;
      case 'batal':
        return Icons.cancel_rounded;
      default:
        return Icons.hourglass_top_rounded;
    }
  }

  @override
  void initState() {
    super.initState();
    // Tandai semua terbaca saat halaman dibuka
    Future.delayed(const Duration(milliseconds: 500), () {
      _service.markAllRead();
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final notifs = _service.notifikasi;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──
            Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: AppTheme.cardBorder)),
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
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.cardBorder),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: AppTheme.primary, size: 18),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      'Notifikasi',
                      style: TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (notifs.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _service.markAllRead();
                        setState(() {});
                      },
                      child: const Text(
                        'Tandai semua',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // ── List Notifikasi ──
            Expanded(
              child: notifs.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: AppTheme.primarySoft,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.notifications_off_rounded,
                                size: 36, color: AppTheme.primary),
                          ),
                          const SizedBox(height: 16),
                          const Text('Belum ada notifikasi',
                              style: TextStyle(
                                  color: AppTheme.textDark,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16)),
                          const SizedBox(height: 6),
                          const Text('Notifikasi booking kamu akan muncul di sini',
                              style: TextStyle(
                                  color: AppTheme.textMuted, fontSize: 13)),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: notifs.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        final notif = notifs[i];
                        final color = _notifColor(notif.type);
                        final bg = _notifBg(notif.type);
                        final icon = _notifIcon(notif.type);

                        return GestureDetector(
                          onTap: () {
                            _service.markRead(notif.id);
                            setState(() {});
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: notif.isRead ? Colors.white : bg,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: notif.isRead
                                    ? AppTheme.cardBorder
                                    : color.withOpacity(0.3),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.cardBorder.withOpacity(0.4),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Icon
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: bg,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                        color: color.withOpacity(0.2)),
                                  ),
                                  child: Icon(icon, color: color, size: 22),
                                ),
                                const SizedBox(width: 12),

                                // Konten
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              notif.title,
                                              style: TextStyle(
                                                color: AppTheme.textDark,
                                                fontSize: 13,
                                                fontWeight: notif.isRead
                                                    ? FontWeight.w500
                                                    : FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          if (!notif.isRead)
                                            Container(
                                              width: 8,
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: color,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        notif.body,
                                        style: const TextStyle(
                                          color: AppTheme.textMid,
                                          fontSize: 12,
                                          height: 1.5,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        _service.timeAgo(notif.time),
                                        style: const TextStyle(
                                          color: AppTheme.textMuted,
                                          fontSize: 11,
                                        ),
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
}