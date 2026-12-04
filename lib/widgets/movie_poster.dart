import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../theme.dart';

/// Widget poster film pintar: pakai foto lokal kalau ada (posterAsset),
/// kalau tidak fallback ke gambar internet (posterUrl).
class MoviePoster extends StatelessWidget {
  final Movie movie;
  final BoxFit fit;

  const MoviePoster({super.key, required this.movie, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    if (movie.posterAsset != null) {
      return Image.asset(
        movie.posterAsset!,
        fit: fit,
        errorBuilder: (c, e, s) => Container(color: kSurfaceAlt, child: Icon(Icons.broken_image_rounded, color: kMuted)),
      );
    }
    return Image.network(
      movie.posterUrl,
      fit: fit,
      errorBuilder: (c, e, s) => Container(color: kSurfaceAlt, child: Icon(Icons.movie_rounded, color: kMuted)),
    );
  }
}