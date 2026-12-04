/// Penyimpanan akun sederhana (in-memory, hilang kalau app ditutup).
/// Cukup untuk simulasi login/register di aplikasi UAS ini.
class UserStore {
  static final List<Map<String, String>> _users = [
    // Akun demo bawaan, biar dosen/pengujian bisa langsung coba tanpa daftar dulu.
    {'email': 'demo@movitime.com', 'password': 'demo123'},
  ];

  static bool exists(String email) {
    return _users.any((u) => u['email']!.toLowerCase() == email.toLowerCase());
  }

  static bool validate(String email, String password) {
    return _users.any((u) =>
        u['email']!.toLowerCase() == email.toLowerCase() && u['password'] == password);
  }

  static void register(String email, String password) {
    _users.add({'email': email, 'password': password});
  }
}