import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';
import 'home_screen.dart';
import '../destination/destination_list_screen.dart';
import '../quiz/quiz_list_screen.dart';
import '../profile/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  void _switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  late final List<Widget> _screens = [
    HomeScreen(onSwitchTab: _switchTab),
    const DestinationListScreen(),
    const QuizListScreen(),
    const ProfileScreen(),
  ];

  final List<_NavItem> _navItems = const [
    _NavItem(icon: Iconsax.home, activeIcon: Iconsax.home_15, label: 'Beranda'),
    _NavItem(icon: Iconsax.map, activeIcon: Iconsax.map5, label: 'Destinasi'),
    _NavItem(
        icon: Iconsax.clipboard_text,
        activeIcon: Iconsax.clipboard_text5,
        label: 'Kuis'),
    _NavItem(
        icon: Iconsax.profile_circle,
        activeIcon: Iconsax.profile_circle,
        label: 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            backgroundColor: Colors.white,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.textHint,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            selectedLabelStyle: GoogleFonts.lora(
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: GoogleFonts.lora(fontSize: 11),
            items: _navItems
                .asMap()
                .entries
                .map(
                  (entry) => BottomNavigationBarItem(
                    icon: Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Icon(
                        _currentIndex == entry.key
                            ? entry.value.activeIcon
                            : entry.value.icon,
                        size: 22,
                      ),
                    ),
                    label: entry.value.label,
                    activeIcon: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Icon(entry.value.activeIcon, size: 22),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}
