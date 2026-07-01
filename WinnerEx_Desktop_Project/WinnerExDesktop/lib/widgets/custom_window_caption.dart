import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import '../theme/app_theme.dart';

class CustomWindowCaption extends StatelessWidget {
  const CustomWindowCaption({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      color: AppTheme.background,
      child: WindowCaption(
        brightness: Brightness.dark,
        backgroundColor: Colors.transparent,
        title: Row(
          children: [
            const Icon(Icons.flash_on, color: AppTheme.accent, size: 18),
            const SizedBox(width: 8),
            Text(
              'WINNEREX DESKTOP',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
