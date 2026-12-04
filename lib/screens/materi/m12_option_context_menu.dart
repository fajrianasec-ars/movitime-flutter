import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../models/movie.dart';
import '../../widgets/movie_poster.dart';
import '../../widgets/tap_scale.dart';

class M12OptionContextMenu extends StatefulWidget {
  const M12OptionContextMenu({super.key});

  @override
  State<M12OptionContextMenu> createState() => _M12OptionContextMenuState();
}

class _M12OptionContextMenuState extends State<M12OptionContextMenu> {
  final Set<String> _favorit = {};

  void _snackbar(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan, style: bodyFont(color: kCream)), backgroundColor: kSurfaceAlt),
    );
  }

  void _contextMenu(BuildContext context, Offset posisi, Movie movie) async {
    final isFav = _favorit.contains(movie.title);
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
              Icon(isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: kGold, size: 18),
              const SizedBox(width: 10),
              Text(isFav ? 'Hapus dari Favorit' : 'Tambah ke Favorit', style: bodyFont(color: kCream, fontSize: 13)),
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
          value: 'hapus',
          child: Row(
            children: [
              const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 18),
              const SizedBox(width: 10),
              Text('Hapus dari Riwayat', style: bodyFont(color: Colors.redAccent, fontSize: 13)),
            ],
          ),
        ),
      ],
    );

    if (pilihan == 'favorit') {
      setState(() {
        isFav ? _favorit.remove(movie.title) : _favorit.add(movie.title);
      });
      _snackbar(isFav ? '${movie.title} dihapus dari favorit' : '${movie.title} ditambahkan ke favorit');
    } else if (pilihan == 'share') {
      _snackbar('Tautan "${movie.title}" berhasil disalin');
    } else if (pilihan == 'hapus') {
      _snackbar('${movie.title} dihapus dari riwayat');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(
        title: Text('12. Option & Context Menu', style: displayFont(fontSize: 16)),
        actions: [
          PopupMenuButton<String>(
            color: kSurface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            icon: Icon(Icons.more_vert_rounded, color: kCream),
            onSelected: (val) => _snackbar('$val dipilih'),
            itemBuilder: (context) => [
              PopupMenuItem(value: 'Pengaturan', child: Text('Pengaturan', style: bodyFont(color: kCream, fontSize: 13))),
              PopupMenuItem(value: 'Bantuan', child: Text('Bantuan', style: bodyFont(color: kCream, fontSize: 13))),
              PopupMenuItem(value: 'Keluar', child: Text('Keluar', style: bodyFont(color: Colors.redAccent, fontSize: 13))),
            ],
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Row(
              children: [
                Icon(Icons.touch_app_rounded, size: 15, color: kMuted),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Tekan lama salah satu poster untuk membuka Context Menu',
                    style: bodyFont(color: kMuted, fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.62,
              ),
              itemCount: nowShowingMovies.length,
              itemBuilder: (context, index) {
                final movie = nowShowingMovies[index];
                final isFav = _favorit.contains(movie.title);
                return GestureDetector(
                  onLongPressStart: (details) => _contextMenu(context, details.globalPosition, movie),
                  child: TapScale(
                    onTap: () => _snackbar('Tap singkat: buka detail ${movie.title}'),
                    child: Container(
                      decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                  child: MoviePoster(movie: movie),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(color: Colors.black.withOpacity(0.55), shape: BoxShape.circle),
                                    child: Icon(
                                      isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                      color: isFav ? kGold : Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  movie.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 12.5),
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  children: [
                                    const Icon(Icons.star_rounded, color: kGold, size: 12),
                                    const SizedBox(width: 2),
                                    Text('${movie.rating}', style: bodyFont(color: kMuted, fontSize: 10.5)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}