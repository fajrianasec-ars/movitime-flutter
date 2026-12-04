import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../models/user_store.dart';

class M11LoginRegister extends StatelessWidget {
  const M11LoginRegister({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: kBgDark,
        appBar: AppBar(
          title: Text('11. Login & Register', style: displayFont(fontSize: 20)),
          bottom: TabBar(
            indicatorColor: kGold,
            labelColor: kGold,
            unselectedLabelColor: kMuted,
            labelStyle: bodyFont(fontSize: 12, weight: FontWeight.w700),
            tabs: const [Tab(text: 'MASUK'), Tab(text: 'DAFTAR')],
          ),
        ),
        body: const TabBarView(children: [_LoginForm(), _RegisterForm()]),
      ),
    );
  }
}

InputDecoration _decor(String label, IconData icon) {
  return InputDecoration(
    labelText: label,
    labelStyle: bodyFont(color: kMuted, fontSize: 13),
    prefixIcon: Icon(icon, color: kGold, size: 20),
    filled: true,
    fillColor: kSurface,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
  );
}

class _LoginForm extends StatefulWidget {
  const _LoginForm();
  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: kGold, width: 2)),
              child: const Icon(Icons.local_movies_rounded, color: kGold, size: 34),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _emailCtrl, style: bodyFont(color: kCream),
              decoration: _decor('Email', Icons.email_rounded),
              validator: (v) => (v == null || v.isEmpty || !v.contains('@')) ? 'Masukkan email yang valid' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _passCtrl, obscureText: true, style: bodyFont(color: kCream),
              decoration: _decor('Password', Icons.lock_rounded),
              validator: (v) => (v == null || v.length < 6) ? 'Minimal 6 karakter' : null,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kGold, foregroundColor: kBgDark,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  final email = _emailCtrl.text.trim();
                  final pass = _passCtrl.text;

                  if (!UserStore.validate(email, pass)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Akun belum terdaftar atau password salah.', style: bodyFont(color: kCream)),
                        backgroundColor: Colors.red.shade900,
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Berhasil masuk ke MoviTime', style: bodyFont(color: kCream)), backgroundColor: kSurface),
                  );
                },
                child: Text('MASUK', style: bodyFont(color: kBgDark, weight: FontWeight.w800, fontSize: 13)),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: kGold.withOpacity(0.06), borderRadius: BorderRadius.circular(10)),
              child: Text(
                'Akun demo untuk uji coba: demo@movitime.com / demo123',
                style: bodyFont(color: kMuted, fontSize: 10.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RegisterForm extends StatefulWidget {
  const _RegisterForm();
  @override
  State<_RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<_RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextFormField(
              controller: _nameCtrl, style: bodyFont(color: kCream),
              decoration: _decor('Nama Lengkap', Icons.person_rounded),
              validator: (v) => (v == null || v.isEmpty) ? 'Nama wajib diisi' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _emailCtrl, style: bodyFont(color: kCream),
              decoration: _decor('Email', Icons.email_rounded),
              validator: (v) => (v == null || v.isEmpty || !v.contains('@')) ? 'Masukkan email yang valid' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _passCtrl, obscureText: true, style: bodyFont(color: kCream),
              decoration: _decor('Password', Icons.lock_rounded),
              validator: (v) => (v == null || v.length < 6) ? 'Minimal 6 karakter' : null,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kGold, foregroundColor: kBgDark,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  final email = _emailCtrl.text.trim();
                  final pass = _passCtrl.text;

                  if (UserStore.exists(email)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Email sudah terdaftar. Silakan masuk di tab Masuk.', style: bodyFont(color: kCream)),
                        backgroundColor: Colors.red.shade900,
                      ),
                    );
                    return;
                  }

                  UserStore.register(email, pass);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Akun MoviTime berhasil dibuat! Silakan masuk di tab Masuk.', style: bodyFont(color: kCream)), backgroundColor: kSurface),
                  );
                  _nameCtrl.clear();
                  _emailCtrl.clear();
                  _passCtrl.clear();
                },
                child: Text('DAFTAR', style: bodyFont(color: kBgDark, weight: FontWeight.w800, fontSize: 13)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}