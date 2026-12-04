import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/movie.dart';
import '../widgets/ticket_stub_card.dart';
import '../widgets/tap_scale.dart';
import '../utils/page_transitions.dart';
import 'booking_flow_page.dart';
import '../widgets/staggered_fade_in.dart';
import '../widgets/movie_poster.dart';
import '../widgets/video_player_widget.dart';
import 'dart:async';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: kBgDark,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            'MOVITIME',
            style: displayFont(fontSize: 26, color: kGold),
          ),
          actions: [
            ValueListenableBuilder<bool>(
              valueListenable: isDarkModeNotifier,
              builder: (context, dark, child) {
                return IconButton(
                  icon: Icon(
                    dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    color: kGold,
                  ),
                  tooltip: dark ? 'Ganti ke Light Mode' : 'Ganti ke Dark Mode',
                  onPressed: toggleTheme,
                );
              },
            ),
          ],
          bottom: TabBar(
            isScrollable: false,
            indicatorColor: kGold,
            labelColor: kGold,
            unselectedLabelColor: kMuted,
            labelStyle: bodyFont(fontSize: 11, weight: FontWeight.w700),
            tabs: const [
              Tab(text: 'MENU'),
              Tab(text: 'POSTER FILM'),
              Tab(text: 'TRAILER'),
              Tab(text: 'ABOUT'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _SedangTayangTab(),
            _GaleriTab(),
            _TrailerTab(),
            _TentangTab(),
          ],
        ),
      ),
    );
  }
}

void _openDetail(BuildContext context, Movie movie) {
  showModalBottomSheet(
    context: context,
    backgroundColor: kSurface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => _MovieDetailSheet(movie: movie),
  );
}

// Context menu — bisa dipanggil dari long-press, klik kanan, atau tombol titik tiga.
void _contextMenuFilm(
  BuildContext context,
  Offset posisi,
  Movie movie,
  Set<String> favorit,
  VoidCallback onFavoritToggle,
) async {
  final isFav = favorit.contains(movie.title);
  final pilihan = await showMenu<String>(
    context: context,
    position: RelativeRect.fromLTRB(posisi.dx, posisi.dy, posisi.dx, posisi.dy),
    color: kSurface,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    items: [
      PopupMenuItem(
        value: 'favorit',
        child: Row(
          children: [
            Icon(
              isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: kGold,
              size: 18,
            ),
            const SizedBox(width: 10),
            Text(
              isFav ? 'Hapus dari Favorit' : 'Tambah ke Favorit',
              style: bodyFont(color: kCream, fontSize: 13),
            ),
          ],
        ),
      ),
      PopupMenuItem(
        value: 'share',
        child: Row(
          children: [
            const Icon(Icons.share_rounded, color: kGold, size: 18),
            const SizedBox(width: 10),
            Text('Bagikan Film', style: bodyFont(color: kCream, fontSize: 13)),
          ],
        ),
      ),
      PopupMenuItem(
        value: 'detail',
        child: Row(
          children: [
            const Icon(Icons.info_outline_rounded, color: kGold, size: 18),
            const SizedBox(width: 10),
            Text('Lihat Detail', style: bodyFont(color: kCream, fontSize: 13)),
          ],
        ),
      ),
    ],
  );

  if (!context.mounted) return;

  if (pilihan == 'favorit') {
    onFavoritToggle();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFav
              ? '${movie.title} dihapus dari favorit'
              : '${movie.title} ditambahkan ke favorit',
          style: bodyFont(color: kCream),
        ),
        backgroundColor: kSurfaceAlt,
      ),
    );
  } else if (pilihan == 'share') {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Tautan "${movie.title}" berhasil disalin',
          style: bodyFont(color: kCream),
        ),
        backgroundColor: kSurfaceAlt,
      ),
    );
  } else if (pilihan == 'detail') {
    _openDetail(context, movie);
  }
}

// Tombol titik tiga kecil — cara paling pasti buka context menu di platform manapun (termasuk web/mouse).
class _MenuDotButton extends StatelessWidget {
  final Movie movie;
  final Set<String> favorit;
  final VoidCallback onFavoritToggle;
  final double size;

  const _MenuDotButton({
    required this.movie,
    required this.favorit,
    required this.onFavoritToggle,
    this.size = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (btnContext) => GestureDetector(
        onTap: () {
          final box = btnContext.findRenderObject() as RenderBox;
          final pos = box.localToGlobal(
            Offset(box.size.width / 2, box.size.height / 2),
          );
          _contextMenuFilm(context, pos, movie, favorit, onFavoritToggle);
        },
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.55),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.more_vert_rounded, color: Colors.white, size: size),
        ),
      ),
    );
  }
}

class _SedangTayangTab extends StatefulWidget {
  const _SedangTayangTab();

  @override
  State<_SedangTayangTab> createState() => _SedangTayangTabState();
}

class _SedangTayangTabState extends State<_SedangTayangTab> {
  final Set<String> _genreTerpilih = {};
  final Set<String> _favorit = {};

  List<String> get _semuaGenre {
    final genreSet = <String>{};
    for (final m in nowShowingMovies) {
      genreSet.addAll(m.genres);
    }
    return genreSet.toList()..sort();
  }

  List<Movie> get _filmTerfilter {
    if (_genreTerpilih.isEmpty) return nowShowingMovies;
    return nowShowingMovies
        .where((m) => m.genres.any((g) => _genreTerpilih.contains(g)))
        .toList();
  }

  VoidCallback _toggleFavorit(Movie movie) {
    return () => setState(() {
      _favorit.contains(movie.title)
          ? _favorit.remove(movie.title)
          : _favorit.add(movie.title);
    });
  }

  @override
  Widget build(BuildContext context) {
    final featured = [...nowShowingMovies]
      ..sort((a, b) => b.rating.compareTo(a.rating));
    final topThree = featured.take(3).toList();
    final filmList = _filmTerfilter;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              'FILM UNGGULAN',
              style: bodyFont(
                color: kGold,
                weight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 220,
            child: PageView.builder(
              controller: PageController(viewportFraction: 0.78),
              itemCount: topThree.length,
              itemBuilder: (context, index) {
                final movie = topThree[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: GestureDetector(
                    onLongPressStart: (details) => _contextMenuFilm(
                      context,
                      details.globalPosition,
                      movie,
                      _favorit,
                      _toggleFavorit(movie),
                    ),
                    onSecondaryTapDown: (details) => _contextMenuFilm(
                      context,
                      details.globalPosition,
                      movie,
                      _favorit,
                      _toggleFavorit(movie),
                    ),
                    child: TapScale(
                      onTap: () => _openDetail(context, movie),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            MoviePoster(movie: movie),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    kBgDark.withOpacity(0.9),
                                  ],
                                ),
                              ),
                            ),
                            if (_favorit.contains(movie.title))
                              Positioned(
                                top: 10,
                                right: 46,
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.55),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.favorite_rounded,
                                    color: kGold,
                                    size: 16,
                                  ),
                                ),
                              ),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: _MenuDotButton(
                                movie: movie,
                                favorit: _favorit,
                                onFavoritToggle: _toggleFavorit(movie),
                              ),
                            ),
                            Positioned(
                              left: 16,
                              right: 16,
                              bottom: 16,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: kGold,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      'UNGGULAN',
                                      style: bodyFont(
                                        color: kBgDark,
                                        fontSize: 9,
                                        weight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    movie.title.toUpperCase(),
                                    style: displayFont(
                                      fontSize: 20,
                                      color: kCream,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star_rounded,
                                        color: kGold,
                                        size: 14,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${movie.rating}',
                                        style: bodyFont(
                                          color: kGold,
                                          fontSize: 11,
                                          weight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // ── FILTER GENRE (CHECKBOX) ──────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Row(
              children: [
                Text(
                  'FILTER GENRE',
                  style: bodyFont(
                    color: kGold,
                    weight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                if (_genreTerpilih.isNotEmpty)
                  TextButton(
                    onPressed: () => setState(() => _genreTerpilih.clear()),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 0),
                    ),
                    child: Text(
                      'Reset',
                      style: bodyFont(color: kMuted, fontSize: 11),
                    ),
                  ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _semuaGenre.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final genre = _semuaGenre[index];
                final aktif = _genreTerpilih.contains(genre);
                return InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => setState(() {
                    aktif
                        ? _genreTerpilih.remove(genre)
                        : _genreTerpilih.add(genre);
                  }),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: aktif ? kGold.withOpacity(0.12) : kSurface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: aktif ? kGold : Colors.transparent,
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 22,
                          height: 22,
                          child: Checkbox(
                            value: aktif,
                            activeColor: kGold,
                            checkColor: kBgDark,
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            onChanged: (_) => setState(() {
                              aktif
                                  ? _genreTerpilih.remove(genre)
                                  : _genreTerpilih.add(genre);
                            }),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          genre,
                          style: bodyFont(
                            fontSize: 12,
                            color: aktif ? kGold : kCream,
                            weight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
            child: Text(
              _genreTerpilih.isEmpty
                  ? 'SEMUA FILM'
                  : 'HASIL FILTER (${filmList.length})',
              style: bodyFont(
                color: kGold,
                weight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
        ),

        if (filmList.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.movie_filter_outlined,
                      color: kMuted.withOpacity(0.5),
                      size: 40,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Tidak ada film untuk genre ini',
                      style: bodyFont(color: kMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final movie = filmList[index];
                return StaggeredFadeIn(
                  index: index,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: GestureDetector(
                      onLongPressStart: (details) => _contextMenuFilm(
                        context,
                        details.globalPosition,
                        movie,
                        _favorit,
                        _toggleFavorit(movie),
                      ),
                      onSecondaryTapDown: (details) => _contextMenuFilm(
                        context,
                        details.globalPosition,
                        movie,
                        _favorit,
                        _toggleFavorit(movie),
                      ),
                      child: Stack(
                        children: [
                          TapScale(
                            onTap: () => _openDetail(context, movie),
                            child: TicketStubCard(movie: movie),
                          ),
                          if (_favorit.contains(movie.title))
                            Positioned(
                              top: 8,
                              right: 40,
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.55),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.favorite_rounded,
                                  color: kGold,
                                  size: 14,
                                ),
                              ),
                            ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: _MenuDotButton(
                              movie: movie,
                              favorit: _favorit,
                              onFavoritToggle: _toggleFavorit(movie),
                              size: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }, childCount: filmList.length),
            ),
          ),
      ],
    );
  }
}

class _MovieDetailSheet extends StatelessWidget {
  final Movie movie;
  const _MovieDetailSheet({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: kMuted.withOpacity(0.4),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            movie.title.toUpperCase(),
            style: displayFont(fontSize: 26, color: kCream),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded, color: kGold, size: 18),
              const SizedBox(width: 4),
              Text(
                '${movie.rating}',
                style: bodyFont(color: kGold, weight: FontWeight.w700),
              ),
              const SizedBox(width: 14),
              Icon(Icons.schedule_rounded, color: kMuted, size: 16),
              const SizedBox(width: 4),
              Text(movie.duration, style: bodyFont(color: kMuted)),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            movie.synopsis,
            style: bodyFont(
              color: kCream,
              fontSize: 13.5,
            ).copyWith(height: 1.5),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kGold,
                foregroundColor: kBgDark,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  fadeScaleRoute(BookingFlowPage(movie: movie)),
                );
              },
              child: Text(
                'PESAN TIKET',
                style: bodyFont(
                  color: kBgDark,
                  weight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GaleriTab extends StatelessWidget {
  const _GaleriTab();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.68,
      ),
      itemCount: nowShowingMovies.length,
      itemBuilder: (context, index) {
        final movie = nowShowingMovies[index];
        return TapScale(
          onTap: () => _openDetail(context, movie),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              fit: StackFit.expand,
              children: [
                MoviePoster(movie: movie),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.85),
                        ],
                      ),
                    ),
                    child: Text(
                      movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: bodyFont(
                        fontSize: 10.5,
                        color: kCream,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TrailerTab extends StatelessWidget {
  const _TrailerTab();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: nowShowingMovies.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final movie = nowShowingMovies[index];
        return TapScale(
          onTap: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: kSurface,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (context) => _TrailerPlayerSheet(movie: movie),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: kSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(14),
                  ),
                  child: SizedBox(
                    width: 90,
                    height: 110,
                    child: MoviePoster(movie: movie),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie.title,
                          style: bodyFont(
                            fontSize: 14,
                            color: kCream,
                            weight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          movie.trailerAsset != null
                              ? 'Trailer resmi • Video asli'
                              : 'Trailer resmi • 2:14',
                          style: bodyFont(fontSize: 11, color: kMuted),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 14),
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: kGold,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.black,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TrailerPlayerSheet extends StatefulWidget {
  final Movie movie;
  const _TrailerPlayerSheet({required this.movie});

  @override
  State<_TrailerPlayerSheet> createState() => _TrailerPlayerSheetState();
}

class _TrailerPlayerSheetState extends State<_TrailerPlayerSheet> {
  bool isPlaying = false;
  double progress = 0.0;
  Timer? _timer;

  void _togglePlay() {
    setState(() => isPlaying = !isPlaying);
    if (isPlaying) {
      _timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
        setState(() {
          progress += 0.012;
          if (progress >= 1.0) {
            progress = 0.0;
            isPlaying = false;
            timer.cancel();
          }
        });
      });
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: kMuted.withOpacity(0.4),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 18),

          widget.movie.trailerAsset != null
              ? VideoPlayerWidget(assetPath: widget.movie.trailerAsset!)
              : Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: MoviePoster(movie: widget.movie),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const SizedBox(
                        height: 200,
                        width: double.infinity,
                      ),
                    ),
                    GestureDetector(
                      onTap: _togglePlay,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: kGold,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: kGold.withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          color: kBgDark,
                          size: 34,
                        ),
                      ),
                    ),
                  ],
                ),

          const SizedBox(height: 16),
          Text(
            widget.movie.title.toUpperCase(),
            style: displayFont(fontSize: 20, color: kCream),
          ),
          Text(
            widget.movie.trailerAsset != null
                ? 'Trailer resmi'
                : 'Trailer resmi • 2:14',
            style: bodyFont(color: kMuted, fontSize: 11.5),
          ),

          if (widget.movie.trailerAsset == null) ...[
            const SizedBox(height: 12),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: kGold,
                inactiveTrackColor: kSurfaceAlt,
                thumbColor: kGold,
                trackHeight: 3,
              ),
              child: Slider(
                value: progress,
                onChanged: (val) => setState(() => progress = val),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TentangTab extends StatelessWidget {
  const _TentangTab();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: kGold, width: 2),
            ),
            child: const Icon(
              Icons.local_movies_rounded,
              size: 44,
              color: kGold,
            ),
          ),
          const SizedBox(height: 20),
          Text('MOVITIME', style: displayFont(fontSize: 30, color: kCream)),
          const SizedBox(height: 10),
          Text(
            'Aplikasi UAS Pemrograman Mobile — pesan tiket bioskop, '
            'temukan film favorit, dan cari jadwal tayang di sekitarmu.',
            textAlign: TextAlign.center,
            style: bodyFont(color: kMuted, fontSize: 13).copyWith(height: 1.5),
          ),
          const SizedBox(height: 22),
          Text(
            'Dibuat oleh Azzahra Fajriana  •  NIM -',
            textAlign: TextAlign.center,
            style: bodyFont(
              color: kGold,
              fontSize: 12,
              weight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
