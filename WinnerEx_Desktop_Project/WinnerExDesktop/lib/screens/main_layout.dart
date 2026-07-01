import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme/app_theme.dart';
import '../widgets/desktop_title_bar.dart';
import 'home_tab.dart';
import 'editor_tab.dart';
import 'console_tab.dart';
import 'settings_tab.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _tabs = [
    const HomeTab(),
    const EditorTab(),
    const ConsoleTab(),
    const SettingsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const DesktopTitleBar(),
          Expanded(
            child: Row(
              children: [
                // Navigation Sidebar
                Container(
                  width: 72,
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    border: Border(
                      right: BorderSide(color: Colors.white.withOpacity(0.05), width: 1),
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      _NavIcon(
                        icon: LucideIcons.layout_dashboard,
                        isSelected: _selectedIndex == 0,
                        onTap: () => setState(() => _selectedIndex = 0),
                      ),
                      _NavIcon(
                        icon: LucideIcons.code_xml,
                        isSelected: _selectedIndex == 1,
                        onTap: () => setState(() => _selectedIndex = 1),
                      ),
                      _NavIcon(
                        icon: LucideIcons.terminal,
                        isSelected: _selectedIndex == 2,
                        onTap: () => setState(() => _selectedIndex = 2),
                      ),
                      const Spacer(),
                      _NavIcon(
                        icon: LucideIcons.settings,
                        isSelected: _selectedIndex == 3,
                        onTap: () => setState(() => _selectedIndex = 3),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
                // Tab Content
                Expanded(
                  child: Container(
                    color: AppTheme.background,
                    child: _tabs[_selectedIndex],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavIcon({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primary.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: isSelected ? AppTheme.accent : Colors.white.withOpacity(0.4),
            size: 22,
          ),
        ),
      ),
    );
  }
}
