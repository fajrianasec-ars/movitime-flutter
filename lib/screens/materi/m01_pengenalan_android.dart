import 'package:flutter/material.dart';
import '../../theme.dart';

class M01PengenalanAndroid extends StatelessWidget {
  const M01PengenalanAndroid({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('1. Pengenalan Android', style: displayFont(fontSize: 22))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: kGold, width: 2)),
                child: const Icon(Icons.local_movies_rounded, size: 60, color: kGold),
              ),
              const SizedBox(height: 24),
              Text('MOVITIME', style: displayFont(fontSize: 34, color: kCream)),
              const SizedBox(height: 8),
              Text('Aplikasi pemesanan tiket bioskop', style: bodyFont(color: kMuted, fontSize: 13)),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    _poin(Icons.confirmation_number_rounded, 'Pesan tiket bioskop dengan mudah'),
                    _poin(Icons.movie_filter_rounded, 'Temukan film yang sedang tayang'),
                    _poin(Icons.place_rounded, 'Cari lokasi bioskop terdekat'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _poin(IconData icon, String text) {
    return ListTile(
      leading: Icon(icon, color: kGold),
      title: Text(text, style: bodyFont(color: kCream, fontSize: 13.5)),
    );
  }
}