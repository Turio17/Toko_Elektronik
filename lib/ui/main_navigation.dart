import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'form_servis.dart';
import 'list_servis.dart';
import 'profile_page.dart';

class MainNavigationPage extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const MainNavigationPage({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 0;
  final GlobalKey<ListServisPageState> _listPageKey = GlobalKey<ListServisPageState>();

  Future<void> _goBackToHome() async {
    setState(() => _selectedIndex = 0);
    await _listPageKey.currentState?.refreshData();
  }

  @override
  Widget build(BuildContext context) {
    final currentPage = _selectedIndex == 0
        ? ListServisPage(key: _listPageKey)
        : _selectedIndex == 1
            ? FormServis(
                key: const ValueKey('add-form-page'),
                onSaved: _goBackToHome,
                onCancelled: _goBackToHome,
              )
            : ProfilePage(
                themeMode: widget.themeMode,
                onThemeModeChanged: widget.onThemeModeChanged,
              );

    return Scaffold(
      body: currentPage,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF6366F1).withValues(alpha: 0.98),
                  const Color(0xFF8B5CF6).withValues(alpha: 0.95),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: NavigationBarTheme(
              data: NavigationBarThemeData(
                height: 70,
                indicatorColor: Colors.white.withValues(alpha: 0.18),
                labelTextStyle: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    );
                  }
                  return GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  );
                }),
                iconTheme: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return const IconThemeData(color: Colors.white, size: 24);
                  }
                  return const IconThemeData(color: Colors.white70, size: 22);
                }),
              ),
              child: NavigationBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) {
                  setState(() => _selectedIndex = index);
                },
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.dashboard_outlined),
                    selectedIcon: Icon(Icons.dashboard),
                    label: 'Beranda',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.add_circle_outline),
                    selectedIcon: Icon(Icons.add_circle),
                    label: 'Tambah',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Profil',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
