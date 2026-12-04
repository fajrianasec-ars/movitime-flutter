class Pertemuan {
  final int nomor;
  final String judul;
  final String deskripsi;

  Pertemuan({
    required this.nomor,
    required this.judul,
    required this.deskripsi,
  });
}

// Daftar pertemuan 1-14. Deskripsi menjelaskan peran tiap materi
// di dalam aplikasi MoviTime (bukan cuma teks generik),
// supaya kerasa nyambung sama tema aplikasi bioskop.
final List<Pertemuan> daftarPertemuan = [
  Pertemuan(
    nomor: 1,
    judul: 'Pengenalan Android',
    deskripsi: 'Konsep dasar & ide awal aplikasi MoviTime',
  ),
  Pertemuan(
    nomor: 2,
    judul: 'Widget pada Android',
    deskripsi: 'Komponen dasar UI: poster, rating, tombol pesan',
  ),
  Pertemuan(
    nomor: 3,
    judul: 'Activity & Intent',
    deskripsi: 'Berpindah dari daftar film ke halaman detail',
  ),
  Pertemuan(
    nomor: 4,
    judul: 'Toast & AlertDialog',
    deskripsi: 'Notifikasi tiket terpesan & konfirmasi pembatalan',
  ),
  Pertemuan(
    nomor: 5,
    judul: 'ListView',
    deskripsi: 'Menyusun daftar jadwal tayang film',
  ),
  Pertemuan(
    nomor: 6,
    judul: 'CheckBox',
    deskripsi: 'Memilih genre film favorit',
  ),
  Pertemuan(
    nomor: 7,
    judul: 'RadioButton',
    deskripsi: 'Memilih jenis kursi: Reguler atau VIP',
  ),
  Pertemuan(
    nomor: 8,
    judul: 'Autocomplete & Spinner',
    deskripsi: 'Mencari judul film & memilih lokasi bioskop',
  ),
  Pertemuan(
    nomor: 9,
    judul: 'Date & Time Picker',
    deskripsi: 'Mengatur tanggal & jam nonton',
  ),
  Pertemuan(
    nomor: 10,
    judul: 'TabLayout & ViewPage',
    deskripsi: 'Halaman detail film: Sinopsis, Jadwal, Review',
  ),
  Pertemuan(
    nomor: 11,
    judul: 'Login & Register Form',
    deskripsi: 'Sistem akun pengguna MoviTime',
  ),
  Pertemuan(
    nomor: 12,
    judul: 'Option Menu & Context Menu',
    deskripsi: 'Menu tambahan: favorit, share, pengaturan',
  ),
  Pertemuan(
    nomor: 13,
    judul: 'Music & Video Player',
    deskripsi: 'Pemutar trailer film',
  ),
  Pertemuan(
    nomor: 14,
    judul: 'Maps API',
    deskripsi: 'Menemukan lokasi bioskop terdekat',
  ),
];