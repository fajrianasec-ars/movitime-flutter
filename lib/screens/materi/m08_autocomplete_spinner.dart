import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../models/movie.dart';

class M08AutocompleteSpinner extends StatefulWidget {
  const M08AutocompleteSpinner({super.key});

  @override
  State<M08AutocompleteSpinner> createState() => _M08AutocompleteSpinnerState();
}

class _M08AutocompleteSpinnerState extends State<M08AutocompleteSpinner> {
  final List<String> bioskopList = [
    'MoviTime Grand Mall', 'MoviTime City Center', 'MoviTime Plaza Barat',
    'MoviTime Central Park', 'MoviTime Summit Point',
  ];

  String bioskopTerpilih = 'MoviTime Grand Mall';
  String? filmDicari;

  InputDecoration _decor() => InputDecoration(
        hintText: 'Ketik judul film...',
        hintStyle: bodyFont(color: kMuted, fontSize: 13),
        filled: true,
        fillColor: kSurface,
        prefixIcon: Icon(Icons.search_rounded, color: kMuted),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('8. Autocomplete & Spinner', style: displayFont(fontSize: 18))),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('CARI JUDUL FILM', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
            const SizedBox(height: 10),
            Autocomplete<String>(
              optionsBuilder: (TextEditingValue value) {
                if (value.text.isEmpty) return const Iterable<String>.empty();
                return nowShowingMovies
                    .map((m) => m.title)
                    .where((t) => t.toLowerCase().contains(value.text.toLowerCase()));
              },
              fieldViewBuilder: (context, controller, focusNode, onSubmit) {
                return TextField(controller: controller, focusNode: focusNode, style: bodyFont(color: kCream), decoration: _decor());
              },
              onSelected: (val) => setState(() => filmDicari = val),
            ),
            if (filmDicari != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: kGold, size: 16),
                  const SizedBox(width: 6),
                  Text('Ditemukan: $filmDicari', style: bodyFont(color: kGold, weight: FontWeight.w600, fontSize: 12.5)),
                ],
              ),
            ],
            const SizedBox(height: 32),
            Text('PILIH LOKASI BIOSKOP', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: bioskopTerpilih,
                  isExpanded: true,
                  dropdownColor: kSurface,
                  icon: const Icon(Icons.expand_more_rounded, color: kGold),
                  style: bodyFont(color: kCream, fontSize: 13.5),
                  items: bioskopList.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
                  onChanged: (val) => setState(() => bioskopTerpilih = val ?? bioskopTerpilih),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.place_rounded, color: kMuted, size: 15),
                const SizedBox(width: 5),
                Text('Bioskop dipilih: $bioskopTerpilih', style: bodyFont(color: kMuted, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}