import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ConsoleTab extends StatelessWidget {
  const ConsoleTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF050508),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text("CONSOLE OUTPUT", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.delete_sweep, color: AppTheme.error),
                onPressed: () {},
              ),
            ],
          ),
          const Divider(color: Colors.white10),
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                    children: [
                      TextSpan(
                        text: "[09:41:02] ",
                        style: TextStyle(color: Colors.white.withOpacity(0.3)),
                      ),
                      const TextSpan(
                        text: "INFO: ",
                        style: TextStyle(color: AppTheme.secondary, fontWeight: FontWeight.bold),
                      ),
                      const TextSpan(
                        text: "WinnerEx Engine initialized successfully.",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
