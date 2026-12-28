import 'package:flutter/material.dart';
import '../core/theme/glass_style.dart';
import '../data/cities_and_azkar.dart';
import 'glass_surface.dart';

class AzkarWidget extends StatelessWidget {
  final AzkarItem item;
  final WidgetStyleConfig style;
  final VoidCallback onNext;

  const AzkarWidget({
    super.key,
    required this.item,
    required this.style,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      style: style,
      onTap: onNext,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${item.categoryEn.toUpperCase()} • ${item.categoryAr}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.9,
                  color: Colors.white.withValues(alpha: 0.72),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'Tap to cycle',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.arabic,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              height: 1.5,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.english,
            style: TextStyle(
              fontSize: 13,
              height: 1.45,
              color: Colors.white.withValues(alpha: 0.82),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item.reference,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF7DD3FC),
            ),
          ),
        ],
      ),
    );
  }
}
