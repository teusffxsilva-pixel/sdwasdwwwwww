import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class EditorScreen extends StatelessWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: AppTheme.glassDecoration,
      child: Row(
        children: [
          // Números de Linha
          Container(
            width: 40,
            color: Colors.black.withOpacity(0.2),
            child: ListView.builder(
              itemCount: 50,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Text(
                  "${index + 1}",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 12),
                ),
              ),
            ),
          ),
          // Área de Texto
          const Expanded(
            child: Padding(
              padding: EdgeInsets.all(12.0),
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
    );
  }
}
