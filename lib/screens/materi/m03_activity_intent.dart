import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../models/movie.dart';
import '../../widgets/movie_poster.dart';

class M03ActivityIntent extends StatelessWidget {
  const M03ActivityIntent({super.key});

  @override
  Widget build(BuildContext context) {
    final movie = nowShowingMovies[2]; // "Laut Yang Hilang"
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('3. Activity & Intent', style: displayFont(fontSize: 20))),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(18)),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(height: 140, width: double.infinity, child: MoviePoster(movie: movie)),
                  ),
                  const SizedBox(height: 16),
                  Text(movie.title.toUpperCase(), style: displayFont(fontSize: 22, color: kCream)),
                  const SizedBox(height: 8),
                  Text(
                    'Halaman ini (Activity A) akan mengirim data film di atas\nke halaman Detail Film (Activity B) menggunakan Intent.',
                    textAlign: TextAlign.center,
                    style: bodyFont(color: kMuted, fontSize: 12.5).copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kGold, foregroundColor: kBgDark,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.confirmation_number_rounded),
                label: Text('LIHAT DETAIL & PESAN', style: bodyFont(color: kBgDark, weight: FontWeight.w800, fontSize: 13)),
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => _DetailFilmPage(movie: movie)),
                  );
                  if (result != null && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$result'), backgroundColor: kSurface),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailFilmPage extends StatelessWidget {
  final Movie movie;
  const _DetailFilmPage({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            backgroundColor: kBgDark,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  MoviePoster(movie: movie),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, kBgDark.withOpacity(0.95)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title.toUpperCase(), style: displayFont(fontSize: 28, color: kCream)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: kGold, size: 18),
                      const SizedBox(width: 4),
                      Text('${movie.rating}', style: bodyFont(color: kGold, weight: FontWeight.w700)),
                      const SizedBox(width: 16),
                      Icon(Icons.schedule_rounded, color: kMuted, size: 16),
                      const SizedBox(width: 4),
                      Text(movie.duration, style: bodyFont(color: kMuted)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(movie.synopsis, style: bodyFont(color: kCream, fontSize: 13.5).copyWith(height: 1.6)),
                  const SizedBox(height: 26),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kGold, foregroundColor: kBgDark,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.pop(context, 'Tiket "${movie.title}" berhasil dikonfirmasi ✓'),
                      child: Text('KONFIRMASI PESANAN', style: bodyFont(color: kBgDark, weight: FontWeight.w800, fontSize: 13)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}