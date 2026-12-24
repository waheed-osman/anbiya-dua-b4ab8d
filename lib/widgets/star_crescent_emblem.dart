import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class StarCrescentEmblem extends StatelessWidget {
  final double size;
  const StarCrescentEmblem({super.key, this.size = 28});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppTheme.accentColor.withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.accentColor, width: 1.2),
      ),
      child: const Center(
        child: Icon(
          Icons.star_rounded,
          color: AppTheme.accentColor,
          size: 16,
        ),
      ),
    );
  }
}
