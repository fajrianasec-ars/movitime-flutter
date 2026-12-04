import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../theme.dart';

/// Pemutar musik/audio dari file asset lokal.
class AudioPlayerWidget extends StatefulWidget {
  final String assetPath; // contoh: 'assets/audio/musik1.mp3'
  final String judul;
  final String subjudul;

  const AudioPlayerWidget({
    super.key,
    required this.assetPath,
    this.judul = 'Judul Lagu',
    this.subjudul = 'Nama Artis',
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  late final AudioPlayer _player;
  bool _isPlaying = false;
  Duration _durasi = Duration.zero;
  Duration _posisi = Duration.zero;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();

    _player.onDurationChanged.listen((d) {
      if (mounted) setState(() => _durasi = d);
    });
    _player.onPositionChanged.listen((p) {
      if (mounted) setState(() => _posisi = p);
    });
    _player.onPlayerComplete.listen((_) {
      if (mounted) setState(() {
        _isPlaying = false;
        _posisi = Duration.zero;
      });
    });
  }

  Future<void> _togglePlay() async {
    // Path asset di audioplayers ditulis TANPA prefix 'assets/'
    final assetSourcePath = widget.assetPath.replaceFirst('assets/', '');
    if (_isPlaying) {
      await _player.pause();
    } else {
      await _player.play(AssetSource(assetSourcePath));
    }
    setState(() => _isPlaying = !_isPlaying);
  }

  String _formatDurasi(Duration d) {
    final menit = d.inMinutes.remainder(60).toString().padLeft(1, '0');
    final detik = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$menit:$detik';
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [kBurgundy, kGold], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _isPlaying ? Icons.graphic_eq_rounded : Icons.music_note_rounded,
              color: Colors.white70,
              size: 46,
            ),
          ),
          const SizedBox(height: 14),
          Text(widget.judul, style: bodyFont(fontSize: 15, color: kCream, weight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(widget.subjudul, style: bodyFont(fontSize: 11.5, color: kMuted)),
          const SizedBox(height: 10),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(activeTrackColor: kGold, inactiveTrackColor: kSurfaceAlt, thumbColor: kGold, trackHeight: 3),
            child: Slider(
              value: _posisi.inSeconds.toDouble().clamp(0, _durasi.inSeconds.toDouble() == 0 ? 1 : _durasi.inSeconds.toDouble()),
              max: _durasi.inSeconds.toDouble() == 0 ? 1 : _durasi.inSeconds.toDouble(),
              onChanged: (value) async {
                final posisiBaru = Duration(seconds: value.toInt());
                await _player.seek(posisiBaru);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_formatDurasi(_posisi), style: bodyFont(fontSize: 10.5, color: kMuted)),
                Text(_formatDurasi(_durasi), style: bodyFont(fontSize: 10.5, color: kMuted)),
              ],
            ),
          ),
          const SizedBox(height: 6),
          IconButton(
            icon: Icon(_isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded, size: 56, color: kGold),
            onPressed: _togglePlay,
          ),
        ],
      ),
    );
  }
}