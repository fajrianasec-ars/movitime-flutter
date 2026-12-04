import 'dart:math';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/movie.dart';
import 'shimmer_box.dart';
import 'movie_poster.dart';

/// Kartu berbentuk tiket sobekan — signature element aplikasi MoviTime.
/// Ada lekukan setengah lingkaran di sisi kiri & kanan poster,
/// dipisah garis putus-putus dari info film.
class TicketStubCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const TicketStubCard({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipPath(
        clipper: _TicketClipper(),
        child: Container(
          height: 140,
          color: kSurface,
          child: Stack(
            children: [
              Row(
                children: [
                  // Poster
                  SizedBox(
                    width: 96,
                    height: 140,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        MoviePoster(movie: movie),
                        Positioned(
                          left: 6,
                          bottom: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star_rounded, color: kGold, size: 13),
                                const SizedBox(width: 2),
                                Text(
                                  movie.rating.toStringAsFixed(1),
                                  style: bodyFont(fontSize: 11, color: kCream, weight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 18),
                  // Info film
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            movie.title.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: displayFont(fontSize: 22, color: kCream),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: movie.genres.map((g) => _genreChip(g)).toList(),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.schedule_rounded, size: 13, color: kMuted),
                              const SizedBox(width: 4),
                              Text(movie.duration, style: bodyFont(fontSize: 12, color: kMuted)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
              ),
              // Garis putus-putus pemisah
              Positioned(
                left: 96,
                top: 10,
                bottom: 10,
                child: CustomPaint(
                  size: const Size(1, double.infinity),
                  painter: _DashedLinePainter(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _genreChip(String g) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: kGold.withOpacity(0.5)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(g, style: bodyFont(fontSize: 10, color: kGold, weight: FontWeight.w600)),
    );
  }
}

/// Clipper: rounded rectangle dengan lekukan setengah lingkaran
/// di sisi kiri & kanan pada posisi tengah tinggi — efek "sobekan tiket".
class _TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double r = 10; // radius sudut
    const double notchR = 9; // radius lekukan
    final double midY = size.height / 2;

    final path = Path()
      ..moveTo(r, 0)
      ..lineTo(size.width - r, 0)
      ..arcToPoint(Offset(size.width, r), radius: const Radius.circular(r))
      ..lineTo(size.width, midY - notchR)
      ..arcToPoint(
        Offset(size.width, midY + notchR),
        radius: const Radius.circular(notchR),
        clockwise: false,
      )
      ..lineTo(size.width, size.height - r)
      ..arcToPoint(Offset(size.width - r, size.height), radius: const Radius.circular(r))
      ..lineTo(r, size.height)
      ..arcToPoint(Offset(0, size.height - r), radius: const Radius.circular(r))
      ..lineTo(0, midY + notchR)
      ..arcToPoint(
        Offset(0, midY - notchR),
        radius: const Radius.circular(notchR),
        clockwise: false,
      )
      ..lineTo(0, r)
      ..arcToPoint(Offset(r, 0), radius: const Radius.circular(r))
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kMuted.withOpacity(0.4)
      ..strokeWidth = 1.2;
    const dashHeight = 4.0;
    const dashSpace = 4.0;
    double y = 0;
    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(0, min(y + dashHeight, size.height)), paint);
      y += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}