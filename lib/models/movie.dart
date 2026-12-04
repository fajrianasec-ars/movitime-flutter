class Movie {
  final String title;
  final List<String> genres;
  final double rating;
  final String duration;
  final String posterSeed;
  final String? posterAsset;
  final String? trailerAsset; // path video lokal, misal 'assets/videos/trailer1.mp4'
  final String synopsis;

  const Movie({
    required this.title,
    required this.genres,
    required this.rating,
    required this.duration,
    required this.posterSeed,
    this.posterAsset,
    this.trailerAsset,
    required this.synopsis,
  });

  String get posterUrl => 'https://picsum.photos/seed/$posterSeed/300/450';
}

final List<Movie> nowShowingMovies = [
  Movie(
    title: 'TOY STORY 5',
    genres: ['ANIMATION'],
    rating: 9.5,
    duration: '102 mins',
    posterSeed: 'midnight-horizon',
    posterAsset: 'assets/images/toystory.jpg',
    trailerAsset: 'assets/videos/toystory.mp4',
    synopsis: 'Sebuah kru pesawat luar angkasa menemukan sinyal misterius yang membawa mereka ke ujung galaksi.',
  ),
  Movie(
    title: 'MINIONS & MONSTERS',
    genres: ['ANIMATION'],
    rating: 9.4,
    duration: '90 mins',
    posterSeed: 'kabut-senja',
    posterAsset: 'assets/images/minion.jpg',
    trailerAsset: 'assets/videos/minion.mp4',
    synopsis: 'Petualangan para Minion di Hollywood tahun 1920-an saat mereka mencari makhluk-makhluk menakutkan untuk film-film monster mereka. Para Minion bekerja sama dengan makhluk hijau untuk menyelamatkan planet ini setelah mereka melepaskan monster-monster berbahaya.',
  ),
  Movie(
    title: 'MOANA 2',
    genres: ['Petualangan', 'Keluarga', 'Animasi'],
    rating: 4.8,
    duration: '1j 40m',
    posterSeed: 'laut-hilang',
    posterAsset: 'assets/images/moana.jpg',
    trailerAsset: 'assets/videos/moana.mp4',
    synopsis: 'Moana menerima panggilan tak terduga dari leluhurnya, Tautai Vasa, untuk melanjutkan misi persatuan. Bersama Maui dan kru barunya, ia harus mengarungi lautan luas Oseania demi mematahkan kutukan dewa badai Nalo yang menenggelamkan pulau mistis Motufetu.',
  ),
  Movie(
    title: 'Sore: Istri dari Masa Depan',
    genres: ['Romance', 'Fantasy'],
    rating: 7.5,
    duration: '1j 59m',
    posterSeed: 'api-abadi',
    posterAsset: 'assets/images/sore.jpg',
    trailerAsset: 'assets/videos/sore.mp4',
    synopsis: 'Sore: Istri dari Masa Depan mengisahkan tentang Jonathan (Dion Wiyoko), seorang fotografer asal Indonesia yang tinggal di luar negeri. Kehidupannya yang diwarnai kebiasaan tidak sehat berubah drastis saat ia kedatangan seorang wanita misterius bernama Sore (Sheila Dara). Sore tiba-tiba muncul di kamarnya dan mengaku sebagai istrinya yang datang dari masa depan untuk mencegah Jonathan meninggal akibat serangan jantung.',
  ),
  Movie(
    title: 'Colony',
    genres: ['Action', 'Thriller'],
    rating: 6.6,
    duration: '2j 2m',
    posterSeed: 'senyum-terakhir',
    posterAsset: 'assets/images/colony.jpg',
    trailerAsset: 'assets/videos/colony.mp4',
    synopsis: 'Mengisahkan sekelompok orang yang terjebak dan dikarantina di dalam sebuah gedung konferensi akibat serangan virus misterius. Yang membuat film ini unik dan menegangkan, para zombienya cerdas, dapat berkomunikasi satu sama lain, dan berevolusi layaknya koloni semut',
  ),
  Movie(
    title: 'Agak Laen: Menyala Pantiku!',
    genres: ['Komedi'],
    rating: 8.1,
    duration: '1j 59m',
    posterSeed: 'bayang-kota',
    posterAsset: 'assets/images/agak.jpg',
    trailerAsset: 'assets/videos/agak.mp4',
    synopsis: 'Setelah berulang kali gagal menjalankan misi sebagai polisi, Bene, Boris, Jegel, dan Oki diberi satu kesempatan terakhir. Mereka harus menyamar dan menyusup ke sebuah panti jompo untuk mencari buronan kasus pembunuhan anak wali kota.',
  ),
];