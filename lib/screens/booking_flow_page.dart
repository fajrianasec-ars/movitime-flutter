import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/movie.dart';
import '../models/user_store.dart';

class BookingFlowPage extends StatefulWidget {
  final Movie movie;
  const BookingFlowPage({super.key, required this.movie});

  @override
  State<BookingFlowPage> createState() => _BookingFlowPageState();
}

class _BookingFlowPageState extends State<BookingFlowPage> {
  final PageController _pageController = PageController();
  int _step = 0;

  static const List<String> _jadwalTayang = ['13:00', '16:30', '19:45', '21:30'];

  DateTime? tanggal;
  String? jamTerpilih;
  String kursi = 'Reguler';

  bool _modeRegister = false;
  final _authFormKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  String? _emailLogin; // email yang berhasil login, dipakai di ringkasan

  final List<String> _stepTitles = ['Jadwal', 'Kursi', 'Akun', 'Konfirmasi'];

  void _snackbar(String pesan, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan, style: bodyFont(color: kCream)),
        backgroundColor: error ? Colors.red.shade900 : kSurfaceAlt,
      ),
    );
  }

  void _next() {
    if (_step == 0 && (tanggal == null || jamTerpilih == null)) {
      _snackbar('Pilih tanggal & jam tayang dulu', error: true);
      return;
    }

    if (_step == 2) {
      if (!(_authFormKey.currentState?.validate() ?? false)) return;

      final email = _emailCtrl.text.trim();
      final pass = _passCtrl.text;

      if (_modeRegister) {
        if (UserStore.exists(email)) {
          _snackbar('Email sudah terdaftar. Silakan masuk (login) saja.', error: true);
          return;
        }
        UserStore.register(email, pass);
        _snackbar('Registrasi berhasil! Sekarang masuk dengan akun barumu.');
        setState(() {
          _modeRegister = false;
          _passCtrl.clear();
        });
        return; // jangan lanjut otomatis, user harus login dulu
      } else {
        if (!UserStore.validate(email, pass)) {
          _snackbar('Akun belum terdaftar atau password salah. Daftar dulu ya.', error: true);
          return;
        }
        _emailLogin = email;
      }
    }

    if (_step < 4) {
      setState(() => _step++);
      _pageController.animateToPage(_step, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  void _back() {
    if (_step > 0) {
      setState(() => _step--);
      _pageController.animateToPage(_step, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(
        title: Text('PESAN TIKET', style: displayFont(fontSize: 20, color: kCream)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: _back),
      ),
      body: Column(
        children: [
          _stepIndicator(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _stepJadwal(),
                _stepKursi(),
                _stepAkun(),
                _stepKonfirmasi(),
                _stepSukses(),
              ],
            ),
          ),
          if (_step < 4) _bottomButton(),
        ],
      ),
    );
  }

  Widget _stepIndicator() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Row(
        children: List.generate(4, (i) {
          final aktif = i <= _step;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Column(
                children: [
                  Container(height: 3, decoration: BoxDecoration(color: aktif ? kGold : kSurfaceAlt, borderRadius: BorderRadius.circular(3))),
                  const SizedBox(height: 6),
                  Text(_stepTitles[i], style: bodyFont(color: aktif ? kGold : kMuted, fontSize: 10, weight: FontWeight.w600)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _bottomButton() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: kGold, foregroundColor: kBgDark,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: _next,
          child: Text(
            _step == 2 && _modeRegister
                ? 'DAFTAR SEKARANG'
                : (_step == 3 ? 'KONFIRMASI PESANAN' : 'LANJUT'),
            style: bodyFont(color: kBgDark, weight: FontWeight.w800, fontSize: 13),
          ),
        ),
      ),
    );
  }

  // STEP 1 — Jadwal
  Widget _stepJadwal() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('PILIH JADWAL TAYANG', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
          Text(widget.movie.title, style: displayFont(fontSize: 20, color: kCream)),
          const SizedBox(height: 20),
          _pickerTile(
            icon: Icons.calendar_month_rounded,
            label: 'Tanggal',
            value: tanggal == null ? 'Pilih tanggal' : '${tanggal!.day}/${tanggal!.month}/${tanggal!.year}',
            onTap: () async {
              final hasil = await showDatePicker(
                context: context, initialDate: DateTime.now(), firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 14)),
                builder: (c, child) => Theme(data: ThemeData.dark().copyWith(colorScheme: ColorScheme.dark(primary: kGold, onPrimary: kBgDark, surface: kSurface, onSurface: kCream)), child: child!),
              );
              if (hasil != null) setState(() => tanggal = hasil);
            },
          ),
          const SizedBox(height: 24),
          Text('JAM TAYANG TERSEDIA', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _jadwalTayang.map((jam) {
              final aktif = jamTerpilih == jam;
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => setState(() => jamTerpilih = jam),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: aktif ? kGold.withOpacity(0.12) : kSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: aktif ? kGold : Colors.transparent, width: 1.4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.schedule_rounded, size: 16, color: aktif ? kGold : kMuted),
                      const SizedBox(width: 8),
                      Text(jam, style: bodyFont(fontSize: 14, color: aktif ? kGold : kCream, weight: FontWeight.w700)),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _pickerTile({required IconData icon, required String label, required String value, required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            Icon(icon, color: kGold),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: bodyFont(color: kMuted, fontSize: 11)),
                  Text(value, style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 14)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: kMuted),
          ],
        ),
      ),
    );
  }

  // STEP 2 — Kursi
  Widget _stepKursi() {
    final opsi = {
      'Reguler': {'harga': 'Rp 35.000', 'desc': 'Kursi standar', 'icon': Icons.event_seat_rounded},
      'VIP': {'harga': 'Rp 65.000', 'desc': 'Lebih lebar & empuk', 'icon': Icons.weekend_rounded},
    };
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('PILIH JENIS KURSI', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
          const SizedBox(height: 16),
          ...opsi.keys.map((key) {
            final data = opsi[key]!;
            final aktif = kursi == key;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => setState(() => kursi = key),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: aktif ? kGold.withOpacity(0.1) : kSurface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: aktif ? kGold : Colors.transparent, width: 1.4),
                  ),
                  child: Row(
                    children: [
                      Radio<String>(value: key, groupValue: kursi, activeColor: kGold, onChanged: (v) => setState(() => kursi = v!)),
                      Icon(data['icon'] as IconData, color: aktif ? kGold : kMuted),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(key, style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 14)),
                            Text(data['desc'] as String, style: bodyFont(color: kMuted, fontSize: 11)),
                          ],
                        ),
                      ),
                      Text(data['harga'] as String, style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 13)),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // STEP 3 — Akun (Login WAJIB terdaftar, atau Register dulu)
  Widget _stepAkun() {
    return Form(
      key: _authFormKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_modeRegister ? 'DAFTAR AKUN BARU' : 'MASUK AKUN UNTUK LANJUT',
                style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
            const SizedBox(height: 4),
            Text(
              _modeRegister
                  ? 'Belum punya akun? Daftar dulu di sini.'
                  : 'Akun harus sudah terdaftar untuk bisa memesan tiket.',
              style: bodyFont(color: kMuted, fontSize: 11.5),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emailCtrl, style: bodyFont(color: kCream),
              decoration: InputDecoration(
                labelText: 'Email', labelStyle: bodyFont(color: kMuted, fontSize: 13),
                prefixIcon: const Icon(Icons.email_rounded, color: kGold, size: 20),
                filled: true, fillColor: kSurface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              validator: (v) => (v == null || v.isEmpty || !v.contains('@')) ? 'Masukkan email yang valid' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _passCtrl, obscureText: true, style: bodyFont(color: kCream),
              decoration: InputDecoration(
                labelText: 'Password', labelStyle: bodyFont(color: kMuted, fontSize: 13),
                prefixIcon: const Icon(Icons.lock_rounded, color: kGold, size: 20),
                filled: true, fillColor: kSurface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              validator: (v) => (v == null || v.length < 6) ? 'Minimal 6 karakter' : null,
            ),
            const SizedBox(height: 14),
            Center(
              child: TextButton(
                onPressed: () => setState(() => _modeRegister = !_modeRegister),
                child: Text(
                  _modeRegister ? 'Sudah punya akun? Masuk di sini' : 'Belum punya akun? Daftar di sini',
                  style: bodyFont(color: kGold, fontSize: 12.5, weight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: kGold.withOpacity(0.06), borderRadius: BorderRadius.circular(10)),
              child: Text(
                'Akun demo untuk uji coba: demo@movitime.com / demo123',
                style: bodyFont(color: kMuted, fontSize: 10.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // STEP 4 — Konfirmasi
  Widget _stepKonfirmasi() {
    final opsiHarga = kursi == 'VIP' ? 'Rp 65.000' : 'Rp 35.000';
    final tanggalText = tanggal == null ? '-' : '${tanggal!.day}/${tanggal!.month}/${tanggal!.year}';
    final jamText = jamTerpilih ?? '-';
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('RINGKASAN PESANAN', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.movie.title, style: displayFont(fontSize: 20, color: kCream)),
                Divider(color: kMuted, height: 28),
                _ringkasanBaris('Tanggal', tanggalText),
                _ringkasanBaris('Jam Tayang', jamText),
                _ringkasanBaris('Kursi', kursi),
                _ringkasanBaris('Akun', _emailLogin ?? '-'),
                Divider(color: kMuted, height: 28),
                _ringkasanBaris('Total', opsiHarga, aksen: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ringkasanBaris(String label, String value, {bool aksen = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: bodyFont(color: kMuted, fontSize: 12.5)),
          Text(value, style: bodyFont(color: aksen ? kGold : kCream, fontSize: aksen ? 16 : 13, weight: FontWeight.w700)),
        ],
      ),
    );
  }

  // STEP 5 — Sukses
  Widget _stepSukses() {
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(color: kGold.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(Icons.check_circle_rounded, color: kGold, size: 56),
          ),
          const SizedBox(height: 20),
          Text('TIKET BERHASIL DIPESAN', style: displayFont(fontSize: 22, color: kCream), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text('${widget.movie.title} • $kursi • ${jamTerpilih ?? ''}', style: bodyFont(color: kMuted, fontSize: 12.5), textAlign: TextAlign.center),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kGold, foregroundColor: kBgDark,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              child: Text('KEMBALI KE BERANDA', style: bodyFont(color: kBgDark, weight: FontWeight.w800, fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }
}