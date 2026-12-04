import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../widgets/video_player_widget.dart';
import '../../widgets/audio_player_widget.dart';

class M13MusicVideoPlayer extends StatelessWidget {
  const M13MusicVideoPlayer({super.key});

  // Ganti path ini sesuai file kamu di assets/videos/ dan assets/audio/.
  static const String _videoAsset = 'assets/videos/moana.mp4';
  static const String _audioAsset = 'assets/audio/moana.mp3';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: kBgDark,
        appBar: AppBar(
          title: Text('13. Music & Video Player', style: displayFont(fontSize: 17)),
          bottom: TabBar(
            indicatorColor: kGold,
            labelColor: kGold,
            unselectedLabelColor: kMuted,
            labelStyle: bodyFont(fontSize: 12, weight: FontWeight.w700),
            tabs: const [Tab(text: 'MUSIC'), Tab(text: 'VIDEO')],
          ),
        ),
        body: TabBarView(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text('', style: bodyFont(color: kMuted, fontSize: 11.5)),
                  const SizedBox(height: 16),
                  const AudioPlayerWidget(
                    assetPath: _audioAsset,
                    judul: 'Sound Moana 2',
                    subjudul: 'Moana',
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('PEMUTAR VIDEO', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text('', style: bodyFont(color: kMuted, fontSize: 11.5)),
                  const SizedBox(height: 16),
                  const VideoPlayerWidget(assetPath: _videoAsset),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}