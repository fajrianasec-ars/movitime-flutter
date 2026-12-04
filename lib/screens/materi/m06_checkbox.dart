import 'package:flutter/material.dart';
import '../../theme.dart';

class M06CheckBox extends StatefulWidget {
  const M06CheckBox({super.key});

  @override
  State<M06CheckBox> createState() => _M06CheckBoxState();
}

class _M06CheckBoxState extends State<M06CheckBox> {
  final Map<String, IconData> genreIcons = {
    'Action': Icons.local_fire_department_rounded,
    'Drama': Icons.theater_comedy_rounded,
    'Horor': Icons.nightlight_round,
    'Komedi': Icons.sentiment_very_satisfied_rounded,
    'Sci-Fi': Icons.rocket_launch_rounded,
    'Romantis': Icons.favorite_rounded,
  };

  final Map<String, bool> dipilih = {
    'Action': true,
    'Drama': false,
    'Horor': false,
    'Komedi': true,
    'Sci-Fi': true,
    'Romantis': false,
  };

  @override
  Widget build(BuildContext context) {
    final terpilih = dipilih.entries.where((e) => e.value).map((e) => e.key).toList();

    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('6. CheckBox', style: displayFont(fontSize: 22))),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('PILIH GENRE FAVORITMU', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
            const SizedBox(height: 4),
            Text('Rekomendasi film akan disesuaikan dengan pilihanmu', style: bodyFont(color: kMuted, fontSize: 11.5)),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.6,
                children: dipilih.keys.map((genre) {
                  final aktif = dipilih[genre]!;
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => setState(() => dipilih[genre] = !aktif),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: aktif ? kGold.withOpacity(0.12) : kSurface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: aktif ? kGold : Colors.transparent, width: 1.4),
                      ),
                      child: Row(
                        children: [
                          Icon(genreIcons[genre], color: aktif ? kGold : kMuted, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(genre, style: bodyFont(color: aktif ? kCream : kMuted, weight: FontWeight.w600, fontSize: 13)),
                          ),
                          Checkbox(
                            value: aktif,
                            activeColor: kGold,
                            checkColor: kBgDark,
                            onChanged: (val) => setState(() => dipilih[genre] = val ?? false),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: kGold.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
              child: Text(
                terpilih.isEmpty ? 'Belum ada genre dipilih' : 'Genre favorit: ${terpilih.join(', ')}',
                style: bodyFont(color: kGold, fontSize: 12.5, weight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}