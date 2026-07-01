import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class EditorTab extends StatelessWidget {
  const EditorTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Editor Toolbar
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          color: AppTheme.surface,
          child: Row(
            children: [
              const Text("UNTITLED.LUA", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const Spacer(),
              _ToolbarButton(icon: Icons.folder_open, label: "OPEN"),
              _ToolbarButton(icon: Icons.save, label: "SAVE"),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow, size: 16),
                label: const Text("EXECUTE"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ],
          ),
        ),
        // Code Area
        Expanded(
          child: Container(
            color: const Color(0xFF050508),
            child: Row(
              children: [
                // Line Numbers
                Container(
                  width: 48,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  color: Colors.black.withOpacity(0.3),
                  child: ListView.builder(
                    itemCount: 100,
                    itemBuilder: (context, index) => Text(
                      "${index + 1}",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white.withOpacity(0.2), fontSize: 12),
                    ),
                  ),
                ),
                // Text Area
                const Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: TextField(
                      maxLines: null,
                      expands: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "-- WinnerEx Luau Script Editor\nprint('Hello WinnerEx!')",
                      ),
                      style: TextStyle(
                        fontFamily: 'monospace',
                        color: AppTheme.accent,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ToolbarButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 16, color: Colors.white.withOpacity(0.6)),
        label: Text(label, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12)),
      ),
    );
  }
}
