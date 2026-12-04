import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import '../theme.dart';

class Cinema {
  final String nama;
  final LatLng lokasi;
  final int studio;
  final double rating;

  Cinema({required this.nama, required this.lokasi, required this.studio, required this.rating});
}

// Contoh koordinat beberapa bioskop asli di Jakarta.
// Ganti/tambah sesuai kota kamu — cek koordinat asli lewat Google Maps
// (klik kanan lokasi di maps.google.com -> koordinat muncul di menu).
final List<Cinema> daftarBioskop = [
  Cinema(nama: 'XXI Plaza Senayan', lokasi: const LatLng(-6.2270, 106.7995), studio: 8, rating: 4.7),
  Cinema(nama: 'CGV Grand Indonesia', lokasi: const LatLng(-6.1955, 106.8230), studio: 6, rating: 4.6),
  Cinema(nama: 'XXI Senayan City', lokasi: const LatLng(-6.2260, 106.7990), studio: 7, rating: 4.8),
  Cinema(nama: 'CGV FX Sudirman', lokasi: const LatLng(-6.2245, 106.7995), studio: 5, rating: 4.5),
  Cinema(nama: 'XXI Kota Kasablanka', lokasi: const LatLng(-6.2245, 106.8420), studio: 9, rating: 4.6),
];

class MapPlaceholder extends StatefulWidget {
  final String title;
  const MapPlaceholder({super.key, this.title = 'Map'});

  @override
  State<MapPlaceholder> createState() => _MapPlaceholderState();
}

class _MapPlaceholderState extends State<MapPlaceholder> {
  final MapController _mapController = MapController();
  LatLng? _posisiSaya;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _ambilLokasi();
  }

  Future<void> _ambilLokasi() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    bool layananAktif = await Geolocator.isLocationServiceEnabled();
    if (!layananAktif) {
      setState(() {
        _loading = false;
        _error = 'GPS/Location service belum aktif. Nyalakan dulu di pengaturan device.';
      });
      return;
    }

    LocationPermission izin = await Geolocator.checkPermission();
    if (izin == LocationPermission.denied) {
      izin = await Geolocator.requestPermission();
      if (izin == LocationPermission.denied) {
        setState(() {
          _loading = false;
          _error = 'Izin lokasi ditolak. Aktifkan izin lokasi untuk aplikasi ini.';
        });
        return;
      }
    }

    if (izin == LocationPermission.deniedForever) {
      setState(() {
        _loading = false;
        _error = 'Izin lokasi ditolak permanen. Buka Settings > Apps untuk mengaktifkan.';
      });
      return;
    }

    try {
      final posisi = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      setState(() {
        _posisiSaya = LatLng(posisi.latitude, posisi.longitude);
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _loading = false;
        _error = 'Gagal mengambil lokasi: $e';
      });
    }
  }

  double _hitungJarakKm(LatLng dari, LatLng ke) {
    const jarak = Distance();
    return jarak.as(LengthUnit.Kilometer, dari, ke);
  }

  @override
  Widget build(BuildContext context) {
    final pusatPeta = _posisiSaya ?? daftarBioskop.first.lokasi;

    final List<MapEntry<Cinema, double?>> bioskopDenganJarak = daftarBioskop.map((c) {
      final jarak = _posisiSaya != null ? _hitungJarakKm(_posisiSaya!, c.lokasi) : null;
      return MapEntry(c, jarak);
    }).toList();

    if (_posisiSaya != null) {
      bioskopDenganJarak.sort((a, b) => (a.value ?? double.infinity).compareTo(b.value ?? double.infinity));
    }

    return Scaffold(
      backgroundColor: kBgDark,
      body: Column(
        children: [
          // ── HEADER ──────────────────────────────────────
          Container(
            width: double.infinity,
            color: kSurface,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: kGold, width: 2)),
                  child: const Icon(Icons.local_movies_rounded, color: kGold, size: 32),
                ),
                const SizedBox(height: 12),
                Text('CINEMA TERDEKAT', style: displayFont(fontSize: 20, color: kCream)),
                const SizedBox(height: 4),
                Text(
                  _posisiSaya == null ? 'Mengambil lokasi kamu...' : 'Diurutkan dari lokasimu sekarang',
                  style: bodyFont(fontSize: 11.5, color: kMuted),
                ),
              ],
            ),
          ),

          if (_error != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  const Icon(Icons.error_outline_rounded, color: Colors.redAccent, size: 20),
                  const SizedBox(width: 10),
                  Expanded(child: Text(_error!, style: bodyFont(fontSize: 11.5, color: Colors.redAccent))),
                  TextButton(
                    onPressed: _ambilLokasi,
                    child: Text('Coba Lagi', style: bodyFont(fontSize: 11.5, color: kGold, weight: FontWeight.w700)),
                  ),
                ],
              ),
            ),

          // ── PETA ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 220,
                child: _loading
                    ? Container(color: kSurface, child: const Center(child: CircularProgressIndicator(color: kGold)))
                    : FlutterMap(
                        mapController: _mapController,
                        options: MapOptions(initialCenter: pusatPeta, initialZoom: 13),
                        children: [
                          TileLayer(
                            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'com.example.movitime',
                          ),
                          MarkerLayer(
                            markers: [
                              if (_posisiSaya != null)
                                Marker(
                                  point: _posisiSaya!,
                                  width: 44,
                                  height: 44,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: kGold,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: kBgDark, width: 3),
                                    ),
                                    child: const Icon(Icons.person_pin_circle_rounded, color: Colors.black, size: 22),
                                  ),
                                ),
                              ...daftarBioskop.map((c) => Marker(
                                    point: c.lokasi,
                                    width: 36,
                                    height: 36,
                                    child: const Icon(Icons.location_on_rounded, color: kGold, size: 34),
                                  )),
                            ],
                          ),
                        ],
                      ),
              ),
            ),
          ),

          // ── LIST BIOSKOP ──────────────────────────────────
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(18),
              itemCount: bioskopDenganJarak.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final entry = bioskopDenganJarak[index];
                final c = entry.key;
                final jarak = entry.value;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => _mapController.move(c.lokasi, 15),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(14)),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(color: kGold.withOpacity(0.1), shape: BoxShape.circle),
                          child: const Icon(Icons.theaters_rounded, color: kGold, size: 20),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(c.nama, style: bodyFont(fontSize: 13.5, color: kCream, weight: FontWeight.w700)),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  Icon(Icons.meeting_room_rounded, size: 12, color: kMuted),
                                  const SizedBox(width: 3),
                                  Text('${c.studio} studio', style: bodyFont(fontSize: 11, color: kMuted)),
                                  const SizedBox(width: 10),
                                  const Icon(Icons.star_rounded, size: 13, color: kGold),
                                  const SizedBox(width: 2),
                                  Text('${c.rating}', style: bodyFont(fontSize: 11, color: kMuted)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (jarak != null)
                          Text('${jarak.toStringAsFixed(1)} km', style: bodyFont(fontSize: 12.5, color: kGold, weight: FontWeight.w700)),
                      ],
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