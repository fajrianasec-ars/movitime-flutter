import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/pertemuan.dart';
import 'materi/m01_pengenalan_android.dart';
import 'materi/m02_widget_android.dart';
import 'materi/m03_activity_intent.dart';
import 'materi/m04_toast_alertdialog.dart';
import 'materi/m05_listview.dart';
import 'materi/m06_checkbox.dart';
import 'materi/m07_radiobutton.dart';
import 'materi/m08_autocomplete_spinner.dart';
import 'materi/m09_date_time_picker.dart';
import 'materi/m10_tablayout_viewpage.dart';
import 'materi/m11_login_register.dart';
import 'materi/m12_option_context_menu.dart';
import 'materi/m13_music_video_player.dart';
import '../widgets/map_placeholder.dart';
import '../widgets/tap_scale.dart';
import '../utils/page_transitions.dart';
import '../widgets/staggered_fade_in.dart';

class ListPertemuanPage extends StatelessWidget {
  const ListPertemuanPage({super.key});

  Widget _getDemoPage(int nomor) {
    switch (nomor) {
      case 1:
        return const M01PengenalanAndroid();
      case 2:
        return const M02WidgetAndroid();
      case 3:
        return const M03ActivityIntent();
      case 4:
        return const M04ToastAlertDialog();
      case 5:
        return const M05ListView();
      case 6:
        return const M06CheckBox();
      case 7:
        return const M07RadioButton();
      case 8:
        return const M08AutocompleteSpinner();
      case 9:
        return const M09DateTimePicker();
      case 10:
        return const M10TabLayoutViewPage();
      case 11:
        return const M11LoginRegister();
      case 12:
        return const M12OptionContextMenu();
      case 13:
        return const M13MusicVideoPlayer();
      case 14:
        return const MapPlaceholder();
      default:
        return const Scaffold(body: Center(child: Text('Materi tidak ditemukan')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      body: Column(
        children: [
          // ── HEADER ──────────────────────────────────────
          Container(
            width: double.infinity,
            color: kSurface,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: kGold, width: 2)),
                  child: const Icon(Icons.theaters_rounded, color: kGold, size: 36),
                ),
                const SizedBox(height: 14),
                Text('DIBALIK LAYAR', style: displayFont(fontSize: 22, color: kCream)),
                const SizedBox(height: 4),
                Text('14 tahap pengembangan aplikasi MoviTime', style: bodyFont(fontSize: 12, color: kMuted)),
              ],
            ),
          ),
          // ── STATS BAR ────────────────────────────────────
          Container(
            color: kSurfaceAlt,
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                _statItem('14', 'Materi'),
                _divider(),
                _statItem('4', 'Interaksi'),
                _divider(),
                _statItem('1', 'Alur Utuh'),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
              itemCount: daftarPertemuan.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final p = daftarPertemuan[index];
                return StaggeredFadeIn(
                  index: index,
                  child: TapScale(
                    onTap: () => Navigator.push(context, fadeScaleRoute(_getDemoPage(p.nomor))),
                    child: Container(
                      decoration: BoxDecoration(color: kSurface, borderRadius: BorderRadius.circular(14)),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 40,
                            child: Text(
                              p.nomor.toString().padLeft(2, '0'),
                              style: displayFont(fontSize: 26, color: kGold),
                            ),
                          ),
                          Container(width: 1, height: 34, color: kMuted.withOpacity(0.25), margin: const EdgeInsets.symmetric(horizontal: 12)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.judul, style: bodyFont(color: kCream, weight: FontWeight.w700, fontSize: 14.5)),
                                const SizedBox(height: 2),
                                Text(p.deskripsi, style: bodyFont(color: kMuted, fontSize: 11.5)),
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

  Widget _statItem(String number, String label) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: kGold, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(number, style: bodyFont(fontSize: 11, color: kBgDark, weight: FontWeight.w700)),
          ),
          const SizedBox(height: 6),
          Text(label, style: bodyFont(fontSize: 11.5, color: kMuted, weight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _divider() => Container(width: 1, height: 50, color: kMuted.withOpacity(0.25));
}