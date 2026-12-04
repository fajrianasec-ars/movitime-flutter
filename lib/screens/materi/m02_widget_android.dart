import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../models/movie.dart';
import '../../widgets/movie_poster.dart';
import '../../widgets/video_player_widget.dart';
import '../../utils/page_transitions.dart';
import '../booking_flow_page.dart';

class M02WidgetAndroid extends StatelessWidget {
  const M02WidgetAndroid({super.key});

  void _pesanTiket(BuildContext context, Movie movie) {
    Navigator.push(context, fadeScaleRoute(BookingFlowPage(movie: movie)));
  }

  void _tampilkanTrailer(BuildContext context, Movie movie) {
    showModalBottomSheet(
      context: context,
      backgroundColor: kSurface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(color: kMuted.withOpacity(0.4), borderRadius: BorderRadius.circular(4)),
                ),
              ),
              const SizedBox(height: 18),
              movie.trailerAsset != null
                  ? VideoPlayerWidget(assetPath: movie.trailerAsset!)
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SizedBox(height: 200, width: double.infinity, child: MoviePoster(movie: movie)),
                    ),
              const SizedBox(height: 14),
              Text(movie.title.toUpperCase(), style: displayFont(fontSize: 18, color: kCream)),
              Text(
                movie.trailerAsset != null ? 'Trailer resmi' : 'Trailer belum tersedia untuk film ini',
                style: bodyFont(color: kMuted, fontSize: 11.5),
              ),
            ],
          ),
        );
      },
    );
  }

  void _bagikan(BuildContext context, Movie movie) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tautan "${movie.title}" berhasil disalin ke clipboard', style: bodyFont(color: kCream)),
        backgroundColor: kSurfaceAlt,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final movie = nowShowingMovies.first;
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('2. Widget pada Android', style: displayFont(fontSize: 20))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Text Widget'),
            _sectionCard(
              child: Text(
                'Text widget dipakai untuk menampilkan judul film, sinopsis, dan info lainnya.',
                style: bodyFont(color: kCream, fontSize: 14).copyWith(height: 1.4),
              ),
            ),
            const SizedBox(height: 20),

            _sectionTitle('Image Widget'),
            _sectionCard(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(height: 80, width: 60, child: MoviePoster(movie: movie)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text('Poster film ditampilkan pakai widget MoviePoster.',
                        style: bodyFont(color: kMuted, fontSize: 12.5)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            _sectionTitle('Button Widget'),
            _sectionCard(
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: kGold, foregroundColor: kBgDark,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    onPressed: () => _pesanTiket(context, movie),
                    child: const Text('Pesan Tiket'),
                  ),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: kGold),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    onPressed: () => _tampilkanTrailer(context, movie),
                    child: Text('Trailer', style: bodyFont(color: kGold)),
                  ),
                  TextButton(
                    onPressed: () => _bagikan(context, movie),
                    child: Text('Bagikan', style: bodyFont(color: kMuted)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            _sectionTitle('Row & Column Widget'),
            _sectionCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _iconLabel(Icons.star_rounded, movie.rating.toString(), kGold),
                  _iconLabel(Icons.schedule_rounded, movie.duration, kMuted),
                  _iconLabel(Icons.local_movies_rounded, movie.genres.first, kMuted),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8, left: 4),
        child: Text(text, style: bodyFont(fontSize: 13, color: kGold, weight: FontWeight.w700)),
      );

  Widget _sectionCard({required Widget child}) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(16)),
        child: child,
      );

  Widget _iconLabel(IconData icon, String label, Color color) => Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.12), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 6),
          Text(label, style: bodyFont(fontSize: 11, color: kMuted)),
        ],
      );
}