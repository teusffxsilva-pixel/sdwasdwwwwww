import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_window_caption.dart';
import 'editor_screen.dart';
import 'settings_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const EditorScreen(),
    const ConsoleScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomWindowCaption(),
          Expanded(
            child: Row(
              children: [
                // Sidebar
                Container(
                  width: 70,
                  color: AppTheme.surface,
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      _buildNavItem(LucideIcons.house, 0),
                      _buildNavItem(LucideIcons.code_xml, 1),
                      _buildNavItem(LucideIcons.terminal, 2),
                      const Spacer(),
                      _buildNavItem(LucideIcons.settings, 3),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                // Main Content
                Expanded(
                  child: Container(
                    color: AppTheme.background,
                    child: _screens[_selectedIndex],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (isSelected)
              Positioned(
                left: 0,
                child: Container(
                  width: 4,
                  height: 24,
                  decoration: BoxDecoration(
                    color: AppTheme.accent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            Icon(
              icon,
              color: isSelected ? AppTheme.accent : Colors.white.withOpacity(0.4),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "WELCOME BACK, USER",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            "WinnerEx Desktop is ready for Luau script management.",
            style: TextStyle(color: Colors.white.withOpacity(0.5)),
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              _buildStatCard("Active Scripts", "12", LucideIcons.file_code),
              const SizedBox(width: 20),
              _buildStatCard("Engine Status", "Ready", LucideIcons.cpu),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.secondary, size: 28),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class ConsoleScreen extends StatelessWidget {
  const ConsoleScreen({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text("CONSOLE LOGS"));
}

// SettingsScreen movido para arquivo separado
