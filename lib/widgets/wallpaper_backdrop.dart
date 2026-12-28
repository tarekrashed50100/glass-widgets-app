import 'package:flutter/material.dart';
import '../core/theme/glass_style.dart';

class WallpaperBackdrop extends StatelessWidget {
  final WallpaperPreset preset;
  final Widget child;

  const WallpaperBackdrop({
    super.key,
    required this.preset,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    List<Color> colors;
    Color orb1;
    Color orb2;

    switch (preset) {
      case WallpaperPreset.ocean:
        colors = const [Color(0xFF091E42), Color(0xFF033D8B), Color(0xFF07132B)];
        orb1 = const Color(0xFF22D3EE);
        orb2 = const Color(0xFF0386FB);
      case WallpaperPreset.dusk:
        colors = const [Color(0xFF1B1335), Color(0xFF3D1D4D), Color(0xFF10162D)];
        orb1 = const Color(0xFFF5B20B);
        orb2 = const Color(0xFFEC4899);
      case WallpaperPreset.emerald:
        colors = const [Color(0xFF072227), Color(0xFF0B3B3C), Color(0xFF091526)];
        orb1 = const Color(0xFF5BE3A1);
        orb2 = const Color(0xFF0EA5E9);
      case WallpaperPreset.midnight:
        colors = const [Color(0xFF141A36), Color(0xFF0B1020), Color(0xFF070A16)];
        orb1 = const Color(0xFF0386FB);
        orb2 = const Color(0xFF22D3EE);
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -80,
            left: -60,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    orb1.withValues(alpha: 0.48),
                    orb1.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            right: -70,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    orb2.withValues(alpha: 0.45),
                    orb2.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
