import 'package:flutter/material.dart';

class AdminDestinasiScreen extends StatefulWidget {
  const AdminDestinasiScreen({super.key});

  @override
  State<AdminDestinasiScreen> createState() => _AdminDestinasiScreenState();
}

class _AdminDestinasiScreenState extends State<AdminDestinasiScreen> {
  final _search = TextEditingController();
  String _selectedKategori = 'Semua';

  final List<Map<String, dynamic>> _destinations = [
    {'id': 1,  'name': 'Pantai Minang Rua',      'kategori': 'Pantai', 'location': 'Lampung Selatan', 'description': 'Pantai indah dengan pasir putih dan air jernih.',                             'imageAsset': 'assets/images/minangrua.jpeg',       'rating': 4.6, 'price': 10000, 'status': 'Aktif',    'bookings': 54},
    {'id': 2,  'name': 'Pantai Gigi Hiu',         'kategori': 'Pantai', 'location': 'Tanggamus',       'description': 'Pantai unik dengan batu karang berbentuk gigi hiu.',                         'imageAsset': 'assets/images/gigihiu.jpg',           'rating': 4.7, 'price': 15000, 'status': 'Aktif',    'bookings': 48},
    {'id': 3,  'name': 'Pantai Walur',            'kategori': 'Pantai', 'location': 'Pesisir Barat',   'description': 'Pantai tersembunyi dengan ombak yang cocok untuk surfing.',                  'imageAsset': 'assets/images/walur.jpeg',            'rating': 4.5, 'price': 15000, 'status': 'Aktif',    'bookings': 32},
    {'id': 4,  'name': 'Pantai Mandiri',          'kategori': 'Pantai', 'location': 'Pesisir Barat',   'description': 'Pantai dengan pemandangan matahari terbenam yang memukau.',                  'imageAsset': 'assets/images/mandiri.jpg',           'rating': 4.4, 'price': 15000, 'status': 'Aktif',    'bookings': 27},
    {'id': 5,  'name': 'Pantai Batu Lapis',       'kategori': 'Pantai', 'location': 'Krui',            'description': 'Pantai dengan formasi batu berlapis yang eksotis.',                          'imageAsset': 'assets/images/batulapis.jpg',         'rating': 4.3, 'price': 10000, 'status': 'Aktif',    'bookings': 21},
    {'id': 6,  'name': 'Pantai Labuhan Jukung',   'kategori': 'Pantai', 'location': 'Krui',            'description': 'Pantai populer di Krui dengan ombak besar favorit peselancar.',              'imageAsset': 'assets/images/labuhanjukung.jpeg',    'rating': 4.5, 'price': 15000, 'status': 'Aktif',    'bookings': 38},
    {'id': 7,  'name': 'Pantai Karang Nyimbor',   'kategori': 'Pantai', 'location': 'Pesisir Barat',   'description': 'Pantai dengan karang unik dan air berwarna biru jernih.',                    'imageAsset': 'assets/images/karangnyimbor.jpeg',   'rating': 4.6, 'price': 15000, 'status': 'Aktif',    'bookings': 29},
    {'id': 8,  'name': 'Pantai Tanjung Setia',    'kategori': 'Pantai', 'location': 'Lampung Selatan', 'description': 'Pantai kelas dunia untuk surfing dengan ombak hingga 7 meter.',              'imageAsset': 'assets/images/tanjungsetia.jpeg',     'rating': 4.3, 'price': 10000, 'status': 'Aktif',    'bookings': 19},
    {'id': 9,  'name': 'Pantai Ketapang',         'kategori': 'Pantai', 'location': 'Pesawaran',       'description': 'Pantai yang tenang dengan suasana pedesaan yang asri.',                      'imageAsset': 'assets/images/ketapang.jpeg',         'rating': 4.4, 'price': 10000, 'status': 'Aktif',    'bookings': 23},
    {'id': 10, 'name': 'Pantai Dewi Mandapa',     'kategori': 'Pantai', 'location': 'Pesawaran',       'description': 'Pantai eksotis dengan hamparan pasir putih dan pohon kelapa.',               'imageAsset': 'assets/images/dewimandapa.jpeg',      'rating': 4.5, 'price': 20000, 'status': 'Aktif',    'bookings': 31},
    {'id': 11, 'name': 'Gunung Pesagi',           'kategori': 'Gunung', 'location': 'Lampung Barat',   'description': 'Gunung tertinggi di Lampung dengan pemandangan spektakuler.',                'imageAsset': 'assets/images/gunung pesagi.jpg',     'rating': 4.6, 'price': 20000, 'status': 'Aktif',    'bookings': 38},
    {'id': 12, 'name': 'Gunung Seminung',         'kategori': 'Gunung', 'location': 'Lampung Barat',   'description': 'Gunung yang menghadap Danau Ranau dengan jalur pendakian indah.',            'imageAsset': 'assets/images/gunung seminung.png',   'rating': 4.5, 'price': 20000, 'status': 'Aktif',    'bookings': 30},
    {'id': 13, 'name': 'Gunung Rajabasa',         'kategori': 'Gunung', 'location': 'Lampung Selatan', 'description': 'Gunung berapi tidak aktif dengan hutan tropis yang lebat.',                  'imageAsset': 'assets/images/gunug rajabsa.jpeg',   'rating': 4.4, 'price': 15000, 'status': 'Aktif',    'bookings': 22},
    {'id': 14, 'name': 'Gunung Betung',           'kategori': 'Gunung', 'location': 'Pesawaran',       'description': 'Gunung dengan jalur pendakian yang menantang dan pemandangan indah.',        'imageAsset': 'assets/images/betung.jpeg',           'rating': 4.3, 'price': 15000, 'status': 'Aktif',    'bookings': 18},
    {'id': 15, 'name': 'Gunung Tanggamus',        'kategori': 'Gunung', 'location': 'Tanggamus',       'description': 'Gunung yang terkenal dengan kawah dan panorama alam yang menakjubkan.',     'imageAsset': 'assets/images/tanggamus.jpeg',        'rating': 4.6, 'price': 20000, 'status': 'Aktif',    'bookings': 35},
    {'id': 16, 'name': 'Gunung Ratai',            'kategori': 'Gunung', 'location': 'Pesawaran',       'description': 'Gunung dengan pemandangan Teluk Lampung dari puncaknya.',                   'imageAsset': 'assets/images/ratai.jpeg',            'rating': 4.3, 'price': 15000, 'status': 'Aktif',    'bookings': 15},
    {'id': 17, 'name': 'Gunung Pesawaran',        'kategori': 'Gunung', 'location': 'Pesawaran',       'description': 'Gunung yang dikelilingi hutan lebat dengan flora dan fauna khas.',           'imageAsset': 'assets/images/pesawaran.jpeg',        'rating': 4.2, 'price': 15000, 'status': 'Nonaktif', 'bookings': 12},
    {'id': 18, 'name': 'Bukit Barisan Selatan',   'kategori': 'Gunung', 'location': 'Lampung Barat',   'description': 'Taman nasional dengan keanekaragaman hayati yang luar biasa.',               'imageAsset': 'assets/images/bukitbarisan.jpeg',     'rating': 4.7, 'price': 20000, 'status': 'Aktif',    'bookings': 42},
    {'id': 19, 'name': 'Gunung Sekincau',         'kategori': 'Gunung', 'location': 'Lampung Barat',   'description': 'Gunung dengan danau kawah di puncaknya dan pemandangan memukau.',            'imageAsset': 'assets/images/sekincau.jpeg',         'rating': 4.4, 'price': 15000, 'status': 'Aktif',    'bookings': 20},
    {'id': 20, 'name': 'Gunung Punggur',          'kategori': 'Gunung', 'location': 'Way Kanan',       'description': 'Gunung yang cocok untuk pendaki pemula dengan jalur yang relatif mudah.',   'imageAsset': 'assets/images/punggur.jpeg',          'rating': 4.1, 'price': 10000, 'status': 'Aktif',    'bookings': 10},
  ];

  int _nextId = 21;

  List<Map<String, dynamic>> get _filtered {
    return _destinations.where((d) {
      final matchSearch = d['name']
          .toString()
          .toLowerCase()
          .contains(_search.text.toLowerCase());
      final matchKat =
          _selectedKategori == 'Semua' || d['kategori'] == _selectedKategori;
      return matchSearch && matchKat;
    }).toList();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _showForm({Map<String, dynamic>? dest}) {
    final nameCtrl   = TextEditingController(text: dest?['name'] ?? '');
    final locCtrl    = TextEditingController(text: dest?['location'] ?? '');
    final priceCtrl  = TextEditingController(text: dest?['price']?.toString() ?? '');
    final descCtrl   = TextEditingController(text: dest?['description'] ?? '');
    final imageCtrl  = TextEditingController(text: dest?['imageAsset'] ?? '');
    final ratingCtrl = TextEditingController(
        text: dest != null ? dest['rating'].toString() : '');
    String kategori = dest?['kategori'] ?? 'Pantai';
    String status   = dest?['status'] ?? 'Aktif';
    final formKey   = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Container(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      width: 40, height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2)),
                    ),
                  ),
                  Row(children: [
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                          color: const Color(0xFF2D3A4A).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8)),
                      child: Icon(
                          dest == null
                              ? Icons.add_location_alt_rounded
                              : Icons.edit_location_alt_rounded,
                          color: const Color(0xFF2D3A4A), size: 16),
                    ),
                    const SizedBox(width: 10),
                    Text(dest == null ? 'Tambah Destinasi' : 'Edit Destinasi',
                        style: const TextStyle(fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1C2B36))),
                  ]),
                  const SizedBox(height: 4),
                  Text(dest == null
                      ? 'Isi data destinasi baru'
                      : 'Perbarui informasi destinasi',
                      style: const TextStyle(fontSize: 12, color: Color(0xFF8C9BAB))),
                  const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(color: Color(0xFFEBEFF4))),
                  _formField(label: 'Nama Destinasi', ctrl: nameCtrl,
                      icon: Icons.place_rounded,
                      hint: 'Contoh: Pantai Minang Rua',
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Nama wajib diisi' : null),
                  const SizedBox(height: 12),
                  _formField(label: 'Lokasi', ctrl: locCtrl,
                      icon: Icons.location_on_rounded,
                      hint: 'Contoh: Lampung Selatan',
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Lokasi wajib diisi' : null),
                  const SizedBox(height: 12),
                  _formField(label: 'Deskripsi', ctrl: descCtrl,
                      icon: Icons.description_rounded,
                      hint: 'Deskripsi singkat...', maxLines: 2),
                  const SizedBox(height: 12),
                  _formField(label: 'Path Asset Gambar', ctrl: imageCtrl,
                      icon: Icons.image_rounded,
                      hint: 'assets/images/nama.jpg'),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(
                      child: _formField(
                          label: 'Harga (Rp)', ctrl: priceCtrl,
                          icon: Icons.payments_rounded, hint: '10000',
                          keyboardType: TextInputType.number,
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return 'Wajib';
                            if (int.tryParse(v.trim()) == null) return 'Angka';
                            return null;
                          }),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _formField(
                          label: 'Rating (0-5)', ctrl: ratingCtrl,
                          icon: Icons.star_rounded, hint: '4.5',
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return null;
                            final val = double.tryParse(v.trim());
                            if (val == null || val < 0 || val > 5) return '0-5';
                            return null;
                          }),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: _dropdownField('Kategori', kategori,
                        ['Pantai', 'Gunung'],
                        (v) => setModal(() => kategori = v!))),
                    const SizedBox(width: 10),
                    Expanded(child: _dropdownField('Status', status,
                        ['Aktif', 'Nonaktif'],
                        (v) => setModal(() => status = v!))),
                  ]),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity, height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (formKey.currentState?.validate() ?? false) {
                          final ratingVal =
                              double.tryParse(ratingCtrl.text.trim()) ?? 0.0;
                          setState(() {
                            if (dest == null) {
                              _destinations.add({
                                'id': _nextId++,
                                'name': nameCtrl.text.trim(),
                                'kategori': kategori,
                                'location': locCtrl.text.trim(),
                                'description': descCtrl.text.trim(),
                                'imageAsset': imageCtrl.text.trim(),
                                'rating': ratingVal,
                                'price': int.tryParse(priceCtrl.text.trim()) ?? 0,
                                'status': status,
                                'bookings': 0,
                              });
                            } else {
                              final idx = _destinations
                                  .indexWhere((d) => d['id'] == dest['id']);
                              if (idx != -1) {
                                _destinations[idx] = {
                                  ...dest,
                                  'name': nameCtrl.text.trim(),
                                  'kategori': kategori,
                                  'location': locCtrl.text.trim(),
                                  'description': descCtrl.text.trim(),
                                  'imageAsset': imageCtrl.text.trim(),
                                  'rating': ratingVal,
                                  'price': int.tryParse(priceCtrl.text.trim()) ??
                                      dest['price'],
                                  'status': status,
                                };
                              }
                            }
                          });
                          Navigator.pop(ctx);
                          _showSnackbar(
                              dest == null
                                  ? '✅ Destinasi berhasil ditambahkan'
                                  : '✅ Destinasi berhasil diperbarui',
                              const Color(0xFF5A8A72));
                        }
                      },
                      icon: Icon(dest == null
                          ? Icons.add_rounded : Icons.save_rounded, size: 16),
                      label: Text(
                          dest == null ? 'Tambah Destinasi' : 'Simpan Perubahan',
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w600)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2D3A4A),
                        foregroundColor: Colors.white, elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity, height: 40,
                    child: TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('Batal',
                            style: TextStyle(color: Color(0xFF8C9BAB)))),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _confirmDelete(Map<String, dynamic> dest) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(children: [
          Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 20),
          SizedBox(width: 8),
          Text('Hapus Destinasi?',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        ]),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Destinasi berikut akan dihapus:',
                style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade100)),
              child: Text('🗺️ ${dest['name']}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF1C2B36))),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal',
                  style: TextStyle(color: Color(0xFF8C9BAB)))),
          ElevatedButton.icon(
            onPressed: () {
              setState(() =>
                  _destinations.removeWhere((d) => d['id'] == dest['id']));
              Navigator.pop(ctx);
              _showSnackbar(
                  '🗑️ "${dest['name']}" dihapus', Colors.redAccent);
            },
            icon: const Icon(Icons.delete_rounded, size: 14),
            label: const Text('Hapus'),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0),
          ),
        ],
      ),
    );
  }

  void _showSnackbar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message,
          style: const TextStyle(fontWeight: FontWeight.w500)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 2),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final list          = _filtered;
    final aktifCount    = _destinations.where((d) => d['status'] == 'Aktif').length;
    final nonaktifCount = _destinations.where((d) => d['status'] == 'Nonaktif').length;

    return Column(
      children: [
        // ── Header ──────────────────────────────────────────────
        Container(
          color: const Color(0xFFF8F9FA),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Expanded(
                      child: Text('Kelola Destinasi',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold,
                              color: Color(0xFF1C2B36), letterSpacing: -0.5),
                          overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: () => _showForm(),
                      icon: const Icon(Icons.add_rounded, size: 14),
                      label: const Text('Tambah',
                          style: TextStyle(fontSize: 12)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2D3A4A),
                        foregroundColor: Colors.white, elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(children: [
                      _summaryChip('${_destinations.length} Total',
                          Icons.place_rounded, const Color(0xFF2D3A4A),
                          const Color(0xFFEBEFF4)),
                      const SizedBox(width: 6),
                      _summaryChip('$aktifCount Aktif',
                          Icons.check_circle_rounded, const Color(0xFF5A8A72),
                          const Color(0xFFDCEDE6)),
                      const SizedBox(width: 6),
                      _summaryChip('$nonaktifCount Nonaktif',
                          Icons.pause_circle_rounded, const Color(0xFFC9A96E),
                          const Color(0xFFF9F4EA)),
                    ]),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFDDE3EA))),
                    child: TextField(
                      controller: _search,
                      onChanged: (_) => setState(() {}),
                      style: const TextStyle(
                          color: Color(0xFF1C2B36), fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: 'Cari destinasi...',
                        hintStyle: TextStyle(color: Color(0xFF8C9BAB)),
                        prefixIcon: Icon(Icons.search_rounded,
                            color: Color(0xFF8C9BAB), size: 18),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12, vertical: 11),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                        children: ['Semua', 'Pantai', 'Gunung']
                            .map((k) => _chip(k))
                            .toList()),
                  ),
                ],
              ),
            ),
          ),
        ),

        // ── Grid destinasi ───────────────────────────────────────
        Expanded(
          child: list.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.place_outlined,
                          size: 48,
                          color: const Color(0xFF8C9BAB).withOpacity(0.4)),
                      const SizedBox(height: 10),
                      const Text('Tidak ada destinasi',
                          style: TextStyle(
                              color: Color(0xFF8C9BAB),
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 20),
                  itemCount: (list.length / 2).ceil(),
                  itemBuilder: (_, rowIdx) {
                    final left  = list[rowIdx * 2];
                    final rightIdx = rowIdx * 2 + 1;
                    final right = rightIdx < list.length ? list[rightIdx] : null;

                    Widget buildCard(Map<String, dynamic> dest) => _DestCard(
                      dest: dest,
                      onEdit: () => _showForm(dest: dest),
                      onDelete: () => _confirmDelete(dest),
                      onToggleStatus: () {
                        setState(() {
                          final idx = _destinations
                              .indexWhere((d) => d['id'] == dest['id']);
                          if (idx != -1) {
                            _destinations[idx]['status'] =
                                _destinations[idx]['status'] == 'Aktif'
                                    ? 'Nonaktif'
                                    : 'Aktif';
                          }
                        });
                        final newStatus =
                            dest['status'] == 'Aktif' ? 'Nonaktif' : 'Aktif';
                        _showSnackbar(
                            'Status diubah ke $newStatus',
                            newStatus == 'Aktif'
                                ? const Color(0xFF5A8A72)
                                : const Color(0xFFC9A96E));
                      },
                    );

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: buildCard(left)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: right != null
                                  ? buildCard(right)
                                  : const SizedBox(),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _summaryChip(
      String label, IconData icon, Color color, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
          color: bgColor, borderRadius: BorderRadius.circular(7)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 11),
        const SizedBox(width: 4),
        Text(label,
            style: TextStyle(
                color: color, fontSize: 10, fontWeight: FontWeight.w700)),
      ]),
    );
  }

  Widget _chip(String label) {
    final active = _selectedKategori == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedKategori = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF2D3A4A) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color: active
                  ? const Color(0xFF2D3A4A)
                  : const Color(0xFFDDE3EA)),
        ),
        child: Text(label,
            style: TextStyle(
                color: active ? Colors.white : const Color(0xFF8C9BAB),
                fontSize: 11,
                fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _formField({
    required String label,
    required TextEditingController ctrl,
    required IconData icon,
    String? hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: const TextStyle(
              fontSize: 11, fontWeight: FontWeight.w600,
              color: Color(0xFF8C9BAB), letterSpacing: 0.3)),
      const SizedBox(height: 5),
      Container(
        decoration: BoxDecoration(
            color: const Color(0xFFF5F6F8),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFDDE3EA))),
        child: TextFormField(
          controller: ctrl,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(color: Color(0xFF1C2B36), fontSize: 13),
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle:
                const TextStyle(color: Color(0xFFB0BEC8), fontSize: 12),
            prefixIcon: maxLines == 1
                ? Icon(icon, color: const Color(0xFF2D3A4A), size: 16)
                : null,
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            errorStyle: const TextStyle(fontSize: 10),
          ),
        ),
      ),
    ]);
  }

  Widget _dropdownField(String label, String value, List<String> options,
      ValueChanged<String?> onChanged) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: const TextStyle(
              fontSize: 11, fontWeight: FontWeight.w600,
              color: Color(0xFF8C9BAB), letterSpacing: 0.3)),
      const SizedBox(height: 5),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
            color: const Color(0xFFF5F6F8),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFDDE3EA))),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            style: const TextStyle(color: Color(0xFF1C2B36), fontSize: 13),
            items: options
                .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    ]);
  }
}

// ─────────────────────────────────────────────
// _DestCard — compact untuk 2-column grid
// ─────────────────────────────────────────────
class _DestCard extends StatelessWidget {
  final Map<String, dynamic> dest;
  final VoidCallback onEdit, onDelete, onToggleStatus;

  const _DestCard({
    required this.dest, required this.onEdit,
    required this.onDelete, required this.onToggleStatus,
  });

  Color get _katColor {
    switch (dest['kategori']) {
      case 'Pantai': return const Color(0xFF2D3A4A);
      case 'Gunung': return const Color(0xFF5A8A72);
      default:       return const Color(0xFF7B7FA8);
    }
  }

  IconData get _katIcon {
    switch (dest['kategori']) {
      case 'Pantai': return Icons.beach_access_rounded;
      case 'Gunung': return Icons.terrain_rounded;
      default:       return Icons.museum_rounded;
    }
  }

  String _formatPrice(int price) => price
      .toString()
      .replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');

  @override
  Widget build(BuildContext context) {
    final bool isAktif    = dest['status'] == 'Aktif';
    final String imgAsset = dest['imageAsset'] ?? '';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(
            color: const Color(0xFF2D3A4A).withOpacity(0.06),
            blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        // ── Gambar ──
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          child: Stack(children: [
            imgAsset.isNotEmpty
                ? Image.asset(
                    imgAsset,
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                        height: 100,
                        color: _katColor.withOpacity(0.08),
                        child: Center(
                            child: Icon(_katIcon, color: _katColor, size: 28))),
                  )
                : Container(
                    height: 100,
                    color: _katColor.withOpacity(0.08),
                    child: Center(
                        child: Icon(_katIcon, color: _katColor, size: 28))),
            Positioned(
              top: 5, right: 5,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                    color: isAktif
                        ? const Color(0xFF5A8A72)
                        : Colors.grey.shade600,
                    borderRadius: BorderRadius.circular(4)),
                child: Text(dest['status'],
                    style: const TextStyle(
                        fontSize: 8, fontWeight: FontWeight.w700,
                        color: Colors.white)),
              ),
            ),
          ]),
        ),

        // ── Body ──
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 7, 8, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Nama
              Text(dest['name'],
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold,
                      color: Color(0xFF1C2B36)),
                  maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              // Lokasi
              Row(children: [
                const Icon(Icons.location_on_rounded,
                    size: 9, color: Color(0xFF8C9BAB)),
                const SizedBox(width: 2),
                Flexible(
                  child: Text(dest['location'],
                      style: const TextStyle(
                          fontSize: 9, color: Color(0xFF8C9BAB)),
                      overflow: TextOverflow.ellipsis),
                ),
              ]),
              const SizedBox(height: 5),
              // Kategori + rating
              Row(children: [
                _statBadge(dest['kategori'], _katColor,
                    _katColor.withOpacity(0.08)),
                const SizedBox(width: 4),
                const Icon(Icons.star_rounded,
                    color: Color(0xFFC9A96E), size: 10),
                const SizedBox(width: 2),
                Text('${dest['rating']}',
                    style: const TextStyle(
                        fontSize: 9, color: Color(0xFF3D5060),
                        fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 4),
              // Harga
              Text('Rp ${_formatPrice(dest['price'] as int)}',
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF2D3A4A),
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              // Booking
              Row(children: [
                const Icon(Icons.receipt_long_rounded,
                    color: Color(0xFF8C9BAB), size: 9),
                const SizedBox(width: 2),
                Text('${dest['bookings']} booking',
                    style: const TextStyle(
                        fontSize: 9, color: Color(0xFF8C9BAB))),
              ]),
              const SizedBox(height: 8),
              const Divider(height: 1, color: Color(0xFFF5F6F8)),
              const SizedBox(height: 6),

              // ── Action row ──
              Row(children: [
                // Toggle status
                Expanded(
                  child: GestureDetector(
                    onTap: onToggleStatus,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      decoration: BoxDecoration(
                          color: isAktif
                              ? Colors.grey.withOpacity(0.07)
                              : const Color(0xFF5A8A72).withOpacity(0.08),
                          borderRadius: BorderRadius.circular(6)),
                      child: Center(
                        child: Icon(
                          isAktif
                              ? Icons.pause_circle_outline_rounded
                              : Icons.play_circle_outline_rounded,
                          size: 14,
                          color: isAktif
                              ? Colors.grey
                              : const Color(0xFF5A8A72),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                // Edit
                _iconBtn(
                  icon: Icons.edit_rounded,
                  color: const Color(0xFF2D3A4A),
                  bgColor: const Color(0xFF2D3A4A).withOpacity(0.08),
                  onTap: onEdit,
                ),
                const SizedBox(width: 5),
                // Hapus
                _iconBtn(
                  icon: Icons.delete_rounded,
                  color: Colors.redAccent,
                  bgColor: Colors.redAccent.withOpacity(0.08),
                  onTap: onDelete,
                ),
              ]),
            ],
          ),
        ),
      ]),
    );
  }

  Widget _iconBtn({
    required IconData icon,
    required Color color,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: bgColor, borderRadius: BorderRadius.circular(6)),
        child: Icon(icon, color: color, size: 13),
      ),
    );
  }

  Widget _statBadge(String label, Color textColor, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
          color: bgColor, borderRadius: BorderRadius.circular(5)),
      child: Text(label,
          style: TextStyle(
              color: textColor, fontSize: 9, fontWeight: FontWeight.w600)),
    );
  }
}