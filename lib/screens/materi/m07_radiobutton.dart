import 'package:flutter/material.dart';
import '../../theme.dart';

class M07RadioButton extends StatefulWidget {
  const M07RadioButton({super.key});

  @override
  State<M07RadioButton> createState() => _M07RadioButtonState();
}

class _M07RadioButtonState extends State<M07RadioButton> {
  String jenisKursi = 'Reguler';

  final Map<String, Map<String, dynamic>> opsi = {
    'Reguler': {'harga': 'Rp 35.000', 'desc': 'Kursi standar, posisi tengah studio', 'icon': Icons.event_seat_rounded},
    'VIP': {'harga': 'Rp 65.000', 'desc': 'Kursi lebih lebar & empuk, baris depan', 'icon': Icons.weekend_rounded},
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('7. RadioButton', style: displayFont(fontSize: 22))),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('PILIH JENIS KURSI', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
            const SizedBox(height: 12),
            ...opsi.keys.map((key) {
              final data = opsi[key]!;
              final aktif = jenisKursi == key;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => setState(() => jenisKursi = key),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: aktif ? kGold.withOpacity(0.1) : kSurface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: aktif ? kGold : Colors.transparent, width: 1.4),
                    ),
                    child: Row(
                      children: [
                        Radio<String>(
                          value: key,
                          groupValue: jenisKursi,
                          activeColor: kGold,
                          onChanged: (val) => setState(() => jenisKursi = val!),
                        ),
                        Icon(data['icon'], color: aktif ? kGold : kMuted, size: 26),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(key, style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 14)),
                              const SizedBox(height: 2),
                              Text(data['desc'], style: bodyFont(color: kMuted, fontSize: 11)),
                            ],
                          ),
                        ),
                        Text(data['harga'], style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 13)),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  Text('Total: ', style: bodyFont(color: kMuted, fontSize: 13)),
                  Text(opsi[jenisKursi]!['harga'], style: displayFont(fontSize: 20, color: kGold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}