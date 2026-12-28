import 'package:flutter/material.dart';
import '../core/theme/glass_style.dart';
import '../data/cities_and_azkar.dart';
import 'glass_surface.dart';

class WeatherWidget extends StatelessWidget {
  final CityPreset city;
  final WidgetStyleConfig style;
  final VoidCallback onCycleCity;

  const WeatherWidget({
    super.key,
    required this.city,
    required this.style,
    required this.onCycleCity,
  });

  int _convertTemp(int c) => style.isCelsius ? c : ((c * 9) ~/ 5 + 32);

  String _fmt(String value) =>
      style.useArabicDigits ? AppData.toArabicDigits(value) : value;

  @override
  Widget build(BuildContext context) {
    final unit = style.isCelsius ? '°C' : '°F';
    final temp = _fmt('${_convertTemp(city.tempC)}°');
    final high = _fmt('${_convertTemp(city.highC)}°');
    final low = _fmt('${_convertTemp(city.lowC)}°');

    return GlassSurface(
      style: style,
      onTap: onCycleCity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  city.nameEn.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                    color: Colors.white.withValues(alpha: 0.76),
                  ),
                ),
              ),
              Icon(
                Icons.wb_sunny_rounded,
                size: 18,
                color: Colors.amber.shade300,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                temp,
                style: const TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  height: 1.0,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  unit,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withValues(alpha: 0.72),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            city.conditionEn,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'H: $high   L: $low',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.68),
            ),
          ),
        ],
      ),
    );
  }
}
