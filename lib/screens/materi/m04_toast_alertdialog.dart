import 'package:flutter/material.dart';
import '../../theme.dart';

class M04ToastAlertDialog extends StatelessWidget {
  const M04ToastAlertDialog({super.key});

  void _showToast(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: kGold, size: 20),
            const SizedBox(width: 10),
            Text('Tiket berhasil dipesan!', style: bodyFont(color: kCream, weight: FontWeight.w600)),
          ],
        ),
        backgroundColor: kSurface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: kSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Row(
          children: [
            const Icon(Icons.warning_rounded, color: kGold),
            const SizedBox(width: 10),
            Text('Batalkan Pesanan?', style: displayFont(fontSize: 18, color: kCream)),
          ],
        ),
        content: Text(
          'Tiket "Midnight Horizon" pukul 19:30 akan dibatalkan.\nTindakan ini tidak dapat diurungkan.',
          style: bodyFont(color: kMuted, fontSize: 13).copyWith(height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('TIDAK', style: bodyFont(color: kMuted, weight: FontWeight.w700)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kBurgundy, foregroundColor: kCream,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Pesanan dibatalkan', style: bodyFont(color: kCream)), backgroundColor: kSurface),
              );
            },
            child: Text('YA, BATALKAN', style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      appBar: AppBar(title: Text('4. Toast & AlertDialog', style: displayFont(fontSize: 20))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.confirmation_number_rounded, size: 56, color: kGold.withOpacity(0.8)),
              const SizedBox(height: 20),
              Text('Simulasi Konfirmasi Tiket', style: displayFont(fontSize: 20, color: kCream)),
              const SizedBox(height: 6),
              Text('Coba interaksi konfirmasi & pembatalan pesanan', style: bodyFont(color: kMuted, fontSize: 12)),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kGold, foregroundColor: kBgDark,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.check_circle_outline_rounded),
                  label: Text('KONFIRMASI TIKET (Toast)', style: bodyFont(color: kBgDark, weight: FontWeight.w800, fontSize: 12.5)),
                  onPressed: () => _showToast(context),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: kBurgundy),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.cancel_outlined, color: Colors.redAccent),
                  label: Text('BATALKAN TIKET (Dialog)', style: bodyFont(color: Colors.redAccent, weight: FontWeight.w700, fontSize: 12.5)),
                  onPressed: () => _showAlertDialog(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}