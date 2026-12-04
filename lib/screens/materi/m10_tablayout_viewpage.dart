import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../models/movie.dart';

class M10TabLayoutViewPage extends StatelessWidget {
  const M10TabLayoutViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final movie = nowShowingMovies[3]; // "Api Abadi"
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: kBgDark,
        appBar: AppBar(
          title: Text('10. TabLayout & ViewPage', style: displayFont(fontSize: 16)),
          bottom: TabBar(
            indicatorColor: kGold,
            labelColor: kGold,
            unselectedLabelColor: kMuted,
            labelStyle: bodyFont(fontSize: 11.5, weight: FontWeight.w700),
            tabs: const [Tab(text: 'SINOPSIS'), Tab(text: 'JADWAL'), Tab(text: 'REVIEW')],
          ),
        ),
        body: TabBarView(
          children: [_sinopsisTab(movie), _jadwalTab(), _reviewTab()],
        ),
      ),
    );
  }

  Widget _sinopsisTab(Movie movie) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(movie.title.toUpperCase(), style: displayFont(fontSize: 24, color: kCream)),
          const SizedBox(height: 6),
          Wrap(spacing: 6, children: movie.genres.map((g) => Chip(
            label: Text(g, style: bodyFont(color: kGold, fontSize: 10.5)),
            backgroundColor: kGold.withOpacity(0.1),
            side: BorderSide(color: kGold.withOpacity(0.4)),
          )).toList()),
          const SizedBox(height: 14),
          Text(movie.synopsis, style: bodyFont(color: kCream, fontSize: 13.5).copyWith(height: 1.6)),
        ],
      ),
    );
  }

  Widget _jadwalTab() {
    final jadwal = ['13:00 • Studio 1', '16:30 • Studio 2 (VIP)', '19:45 • Studio 1', '21:30 • Studio 3'];
    return ListView.separated(
      padding: const EdgeInsets.all(18),
      itemCount: jadwal.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            const Icon(Icons.schedule_rounded, color: kGold, size: 18),
            const SizedBox(width: 10),
            Text(jadwal[i], style: bodyFont(color: kCream, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _reviewTab() {
    final reviews = [
      {'nama': 'Dinda R.', 'rating': 5, 'komentar': 'Visualnya keren banget, alur cerita rapi!'},
      {'nama': 'Fajar A.', 'rating': 4, 'komentar': 'Seru, walau endingnya agak buru-buru.'},
      {'nama': 'Salsa P.', 'rating': 5, 'komentar': 'Wajib nonton di bioskop, sound systemnya nampol.'},
    ];
    return ListView.separated(
      padding: const EdgeInsets.all(18),
      itemCount: reviews.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final r = reviews[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(r['nama'] as String, style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 12.5)),
                  const Spacer(),
                  ...List.generate(5, (i) => Icon(
                        i < (r['rating'] as int) ? Icons.star_rounded : Icons.star_border_rounded,
                        color: kGold, size: 14,
                      )),
                ],
              ),
              const SizedBox(height: 6),
              Text(r['komentar'] as String, style: bodyFont(color: kMuted, fontSize: 12)),
            ],
          ),
        );
      },
    );
  }
}