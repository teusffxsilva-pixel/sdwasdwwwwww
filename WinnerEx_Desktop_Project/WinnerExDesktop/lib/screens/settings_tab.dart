import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("SETTINGS", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          _SettingRow(
            title: "Auto-Attach",
            description: "Automatically attach to Roblox process on startup",
            value: true,
          ),
          const Divider(color: Colors.white10, height: 32),
          _SettingRow(
            title: "Discord RPC",
            description: "Show WinnerEx activity on your Discord profile",
            value: false,
          ),
          const Divider(color: Colors.white10, height: 32),
          _SettingRow(
            title: "FPS Unlocker",
            description: "Remove the 60 FPS cap from Roblox client",
            value: true,
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppTheme.glassDecoration,
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppTheme.accent),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("WinnerEx Desktop v1.0.0", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Developed for high-performance script management", style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const Spacer(),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text("CHECK FOR UPDATES"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  final String title;
  final String description;
  final bool value;

  const _SettingRow({
    required this.title,
    required this.description,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(description, style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.5))),
          ],
        ),
        const Spacer(),
        Switch(
          value: value,
          onChanged: (v) {},
          activeColor: AppTheme.accent,
        ),
      ],
    );
  }
}
