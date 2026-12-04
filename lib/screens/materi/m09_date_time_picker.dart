import 'package:flutter/material.dart';
import '../../theme.dart';

class M09DateTimePicker extends StatefulWidget {
  const M09DateTimePicker({super.key});

  @override
  State<M09DateTimePicker> createState() => _M09DateTimePickerState();
}

class _M09DateTimePickerState extends State<M09DateTimePicker> {
  DateTime? tanggalNonton;
  TimeOfDay? jamNonton;

  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 14)),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark(primary: kGold, onPrimary: kBgDark, surface: kSurface, onSurface: kCream),
        ),
        child: child!,
      ),
    );
    if (hasil != null) setState(() => tanggalNonton = hasil);
  }

  Future<void> _pilihJam() async {
    final hasil = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 19, minute: 30),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark(primary: kGold, onPrimary: kBgDark, surface: kSurface, onSurface: kCream),
        ),
        child: child!,
      ),
    );
    if (hasil != null) setState(() => jamNonton = hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('9. Date & Time Picker', style: displayFont(fontSize: 20))),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ATUR JADWAL NONTONMU', style: bodyFont(color: kGold, weight: FontWeight.w700, fontSize: 12)),
            const SizedBox(height: 14),
            _kartuPicker(
              icon: Icons.calendar_month_rounded,
              label: 'Tanggal Tayang',
              value: tanggalNonton == null ? 'Pilih tanggal' : '${tanggalNonton!.day}/${tanggalNonton!.month}/${tanggalNonton!.year}',
              onTap: _pilihTanggal,
            ),
            const SizedBox(height: 12),
            _kartuPicker(
              icon: Icons.access_time_filled_rounded,
              label: 'Jam Tayang',
              value: jamNonton == null ? 'Pilih jam' : jamNonton!.format(context),
              onTap: _pilihJam,
            ),
            const Spacer(),
            if (tanggalNonton != null && jamNonton != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: kGold.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    const Icon(Icons.event_available_rounded, color: kGold),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Terjadwal: ${tanggalNonton!.day}/${tanggalNonton!.month}/${tanggalNonton!.year} pukul ${jamNonton!.format(context)}',
                        style: bodyFont(color: kGold, fontSize: 12.5, weight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _kartuPicker({required IconData icon, required String label, required String value, required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: kGold.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: kGold, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: bodyFont(color: kMuted, fontSize: 11)),
                  const SizedBox(height: 2),
                  Text(value, style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 14)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: kMuted),
          ],
        ),
      ),
    );
  }
}