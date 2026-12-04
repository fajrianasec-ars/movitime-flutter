import 'package:flutter/material.dart';
import '../../theme.dart';

class M05ListView extends StatelessWidget {
  const M05ListView({super.key});

  @override
  Widget build(BuildContext context) {
    final jadwal = [
      {'waktu': '10:00', 'studio': 'Studio 1', 'kursi': '42/60 tersedia'},
      {'waktu': '13:15', 'studio': 'Studio 2 (VIP)', 'kursi': '18/40 tersedia'},
      {'waktu': '16:00', 'studio': 'Studio 1', 'kursi': '55/60 tersedia'},
      {'waktu': '19:30', 'studio': 'Studio 3', 'kursi': '10/60 tersedia'},
      {'waktu': '21:45', 'studio': 'Studio 2 (VIP)', 'kursi': '35/40 tersedia'},
    ];

    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('5. ListView', style: displayFont(fontSize: 22))),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
            child: Text('JADWAL TAYANG HARI INI', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: jadwal.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final j = jadwal[index];
                return Material(
                  color: kSurface,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Jadwal ${j['waktu']} dipilih'), backgroundColor: kSurfaceAlt),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(color: kGold.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                            child: Text(j['waktu']!, style: displayFont(fontSize: 18, color: kGold)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(j['studio']!, style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 13.5)),
                                const SizedBox(height: 3),
                                Text(j['kursi']!, style: bodyFont(color: kMuted, fontSize: 11.5)),
                              ],
                            ),
                          ),
                          Icon(Icons.chevron_right_rounded, color: kMuted),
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