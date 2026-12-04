import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import '../theme.dart';
import 'beranda_page.dart';
import 'list_pertemuan_page.dart';
import 'profile_page.dart';
import '../widgets/map_placeholder.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Dengarkan perubahan tema — begitu toggle ditekan, halaman ini
    // (dan semua isinya) langsung digambar ulang seketika.
    isDarkModeNotifier.addListener(_onThemeChanged);
  }

  @override
  void dispose() {
    isDarkModeNotifier.removeListener(_onThemeChanged);
    super.dispose();
  }

  void _onThemeChanged() {
    if (mounted) setState(() {});
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return BerandaPage();
      case 1:
        return ListPertemuanPage();
      case 2:
        return MapPlaceholder(title: 'Map');
      case 3:
        return ProfilePage();
      default:
        return BerandaPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgDark,
      body: _buildPage(_currentIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: kSurface,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, -4)),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SalomonBottomBar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
              selectedItemColor: kGold,
              unselectedItemColor: kMuted,
              items: [
                SalomonBottomBarItem(
                  icon: const Icon(Icons.local_movies_rounded),
                  title: const Text('Beranda'),
                  selectedColor: kGold,
                ),
                SalomonBottomBarItem(
                  icon: const Icon(Icons.theaters_rounded),
                  title: const Text('List'),
                  selectedColor: kGold,
                ),
                SalomonBottomBarItem(
                  icon: const Icon(Icons.map_rounded),
                  title: const Text('Map'),
                  selectedColor: kGold,
                ),
                SalomonBottomBarItem(
                  icon: const Icon(Icons.person_rounded),
                  title: const Text('Profile'),
                  selectedColor: kGold,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}