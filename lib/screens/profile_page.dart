import 'dart:math';
import 'package:flutter/material.dart';
import '../theme.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(
        title: null,
        backgroundColor: kBgDark,
        foregroundColor: kCream,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert, color: kCream),
            color: kSurface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            onSelected: (String value) => _handleMenuSelection(value),
            itemBuilder: (BuildContext context) => [
              _menuItem('edit', Icons.edit, 'Edit Profile'),
              _menuItem('settings', Icons.settings, 'Settings'),
              _menuItem('share', Icons.share, 'Share Profile'),
              _menuItem('help', Icons.help, 'Help'),
              _menuItem('about', Icons.info, 'About'),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── HEADER ──────────────────────────────────────
            Container(
              width: double.infinity,
              color: kSurface,
              padding: const EdgeInsets.only(top: 30, bottom: 20),
              child: Column(
                children: [
                  // Ganti fotoPath di bawah ini dengan path foto kamu sendiri.
                  // Contoh: const _StarAvatar(fotoPath: 'assets/images/foto_profil.jpg'),
                  // Kalau mau kembali ke ikon placeholder, hapus parameternya lagi:
                  // const _StarAvatar(),
                  const _StarAvatar(fotoPath: 'assets/images/profile.jpeg'),
                  const SizedBox(height: 14),
                  Text('AZZAHRA FAJRIANA', style: displayFont(fontSize: 20, color: kCream)),
                  const SizedBox(height: 2),
                  Text('Sistem Informasi', style: bodyFont(fontSize: 13, color: kMuted)),
                  Text('NIM: 241011701336', style: bodyFont(fontSize: 11.5, color: kMuted)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => _showSnackBar('Pesan terkirim'),
                        icon: const Icon(Icons.message, size: 16),
                        label: Text('Message', style: bodyFont(fontSize: 12.5, color: kBgDark, weight: FontWeight.w700)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kGold,
                          foregroundColor: kBgDark,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: () => _showSnackBar('Kamu mengikuti profil ini'),
                        icon: const Icon(Icons.person_add, size: 16),
                        label: Text('Follow', style: bodyFont(fontSize: 12.5, color: kGold, weight: FontWeight.w700)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: kGold,
                          side: const BorderSide(color: kGold),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── STATS BAR ────────────────────────────────────
            Container(
              color: kSurfaceAlt,
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  _statItem('228', 'Followers'),
                  _divider(),
                  _statItem('100', 'Following'),
                  _divider(),
                  _statItem('76', 'Friends'),
                ],
              ),
            ),

            // ── BODY ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle('Data Akademik'),
                  const SizedBox(height: 8),
                  _infoCard([
                    _infoItem(Icons.school_outlined, 'Mata Kuliah', 'Mobile Programming'),
                    _infoItem(Icons.person_outline, 'Dosen', 'Yudi Permana'),
                    _infoItem(Icons.account_balance_outlined, 'Universitas', 'Pamulan'),
                  ]),
                  const SizedBox(height: 18),

                  _sectionTitle('Data Mahasiswa'),
                  const SizedBox(height: 8),
                  _infoCard([
                    _infoItem(Icons.badge_outlined, 'Nama Lengkap', 'Azzahra Fajriana'),
                    _infoItem(Icons.tag, 'NIM', '241011701336'),
                    _infoItem(Icons.home_outlined, 'Asal', 'Tangerang'),
                  ]),
                  const SizedBox(height: 18),

                  // ── MINAT ──────────────────────────────────
                  _sectionTitle('Minat'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _minatChip(Icons.palette_outlined, 'UI/UX'),
                      const SizedBox(width: 10),
                      _minatChip(Icons.code_outlined, 'Front End'),
                      const SizedBox(width: 10),
                      _minatChip(Icons.dns_outlined, 'Back End'),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // ── SKILLS ──────────────────────────────────
                  _sectionTitle('Skills'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _skillChip('Flutter'),
                      _skillChip('Dart'),
                      _skillChip('Firebase'),
                      _skillChip('REST API'),
                      _skillChip('Git'),
                      _skillChip('Figma'),
                    ],
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  PopupMenuItem<String> _menuItem(String value, IconData icon, String label) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: kGold, size: 19),
          const SizedBox(width: 10),
          Text(label, style: bodyFont(fontSize: 13, color: kCream)),
        ],
      ),
    );
  }

  void _handleMenuSelection(String value) {
    switch (value) {
      case 'edit':
        _showSnackBar('Edit Profile');
        break;
      case 'settings':
        _showSnackBar('Settings dibuka');
        break;
      case 'share':
        _showDialog('Share Profile', 'Bagikan tautan profil ke orang lain?');
        break;
      case 'help':
        _showSnackBar('Pusat bantuan dibuka');
        break;
      case 'about':
        _showDialog(
          'About',
          'Profile Page\nMoviTime — Pertemuan 12\n\nDemo Option Menu & Context Menu\n\nDibuat dengan Flutter',
        );
        break;
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: bodyFont(color: kCream)),
        backgroundColor: kSurfaceAlt,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: kSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title, style: displayFont(fontSize: 18, color: kCream)),
        content: Text(message, style: bodyFont(color: kMuted, fontSize: 13).copyWith(height: 1.5)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK', style: bodyFont(color: kGold, weight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _minatChip(IconData icon, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: kGold.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kGold.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: kGold, size: 24),
            const SizedBox(height: 6),
            Text(label, textAlign: TextAlign.center, style: bodyFont(fontSize: 11.5, color: kCream, weight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String number, String label) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: kGold, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(number, style: bodyFont(fontSize: 11, color: kBgDark, weight: FontWeight.w700)),
          ),
          const SizedBox(height: 6),
          Text(label, style: bodyFont(fontSize: 11.5, color: kMuted, weight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _divider() => Container(width: 1, height: 50, color: kMuted.withOpacity(0.25));

  Widget _sectionTitle(String title) {
    return Row(
      children: [
        Container(width: 3, height: 16, decoration: BoxDecoration(color: kGold, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 8),
        Text(title, style: bodyFont(fontSize: 13.5, color: kCream, weight: FontWeight.w700)),
      ],
    );
  }

  Widget _infoCard(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(14)),
      child: Column(children: items),
    );
  }

  Widget _infoItem(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: kMuted.withOpacity(0.12), width: 0.8))),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: kGold.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: kGold, size: 17),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: bodyFont(fontSize: 10.5, color: kMuted)),
                Text(value, style: bodyFont(fontSize: 13, color: kCream, weight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _skillChip(String skill) {
    return Chip(
      label: Text(skill, style: bodyFont(fontSize: 11.5, color: kCream, weight: FontWeight.w600)),
      backgroundColor: kGold.withOpacity(0.08),
      side: BorderSide(color: kGold.withOpacity(0.3)),
      avatar: CircleAvatar(
        backgroundColor: kGold,
        radius: 10,
        child: Text(skill[0], style: TextStyle(fontSize: 10, color: kBgDark, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// ── ANIMASI RING BINTANG (kesan lampu sorot berkelip) ────────
class _StarAvatar extends StatefulWidget {
  final String? fotoPath;
  const _StarAvatar({this.fotoPath});

  @override
  State<_StarAvatar> createState() => _StarAvatarState();
}

class _StarAvatarState extends State<_StarAvatar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      height: 130,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) => CustomPaint(
              size: const Size(130, 130),
              painter: _StarRingPainter(
                angle: _controller.value * 2 * pi,
                count: 6,
                radius: 56,
                starSize: 9,
                color: kGold,
                twinkleOffset: 0,
                progress: _controller.value,
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) => CustomPaint(
              size: const Size(130, 130),
              painter: _StarRingPainter(
                angle: -_controller.value * 2 * pi,
                count: 8,
                radius: 60,
                starSize: 5,
                color: kBurgundy,
                twinkleOffset: pi / 3,
                progress: _controller.value,
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) => CustomPaint(
              size: const Size(130, 130),
              painter: _StarRingPainter(
                angle: _controller.value * 2 * pi * 1.5,
                count: 4,
                radius: 48,
                starSize: 7,
                color: kGold,
                twinkleOffset: pi / 5,
                progress: _controller.value,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: kGold, width: 2)),
            child: CircleAvatar(
              radius: 42,
              backgroundColor: kSurfaceAlt,
              backgroundImage: widget.fotoPath != null ? AssetImage(widget.fotoPath!) : null,
              child: widget.fotoPath == null
                  ? const Icon(Icons.person_rounded, size: 44, color: kGold)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _StarRingPainter extends CustomPainter {
  final double angle;
  final int count;
  final double radius;
  final double starSize;
  final Color color;
  final double twinkleOffset;
  final double progress;

  const _StarRingPainter({
    required this.angle,
    required this.count,
    required this.radius,
    required this.starSize,
    required this.color,
    required this.twinkleOffset,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < count; i++) {
      final baseAngle = (2 * pi / count) * i + angle;
      final x = cx + cos(baseAngle) * radius;
      final y = cy + sin(baseAngle) * radius;
      final twinkle = 0.5 + 0.5 * sin(progress * 2 * pi * 2 + twinkleOffset + i);

      paint.color = color.withOpacity(twinkle.clamp(0.3, 1.0));
      _drawStar(canvas, paint, x, y, starSize);
    }
  }

  void _drawStar(Canvas canvas, Paint paint, double x, double y, double size) {
    final path = Path();
    for (int i = 0; i < 5; i++) {
      final outerAngle = (i * 4 * pi / 5) - pi / 2;
      final innerAngle = outerAngle + (2 * pi / 10);
      final ox = x + cos(outerAngle) * size;
      final oy = y + sin(outerAngle) * size;
      final ix = x + cos(innerAngle) * size * 0.4;
      final iy = y + sin(innerAngle) * size * 0.4;
      if (i == 0) {
        path.moveTo(ox, oy);
      } else {
        path.lineTo(ox, oy);
      }
      path.lineTo(ix, iy);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_StarRingPainter old) =>
      old.angle != angle ||
      old.count != count ||
      old.radius != radius ||
      old.starSize != starSize ||
      old.color != color ||
      old.twinkleOffset != twinkleOffset ||
      old.progress != progress;
}