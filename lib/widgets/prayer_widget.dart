import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/theme/glass_style.dart';
import '../data/cities_and_azkar.dart';
import '../services/prayer_service.dart';
import 'glass_surface.dart';

class PrayerWidget extends StatelessWidget {
  final PrayerSnapshot snapshot;
  final WidgetStyleConfig style;

  const PrayerWidget({
    super.key,
    required this.snapshot,
    required this.style,
  });

  String _fmt(String value) =>
      style.useArabicDigits ? AppData.toArabicDigits(value) : value;

  @override
  Widget build(BuildContext context) {
    final h = snapshot.remaining.inHours.toString().padLeft(2, '0');
    final m = (snapshot.remaining.inMinutes % 60).toString().padLeft(2, '0');
    final s = (snapshot.remaining.inSeconds % 60).toString().padLeft(2, '0');
    final countdown = _fmt('$h:$m:$s');
    final nextAt = _fmt(DateFormat('hh:mm a').format(snapshot.nextPrayerTime));

    return GlassSurface(
      style: style,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'NEXT PRAYER',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                  color: Colors.white.withValues(alpha: 0.72),
                ),
              ),
              Text(
                '${snapshot.nextPrayerNameEn} • ${snapshot.nextPrayerNameAr}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF7DD3FC),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                countdown,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                  color: Colors.white,
                ),
              ),
              Text(
                nextAt,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            children: snapshot.allTimes.entries.map((entry) {
              final isNext = entry.key == snapshot.nextPrayerNameEn;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isNext
                      ? style.accentColor.withValues(alpha: 0.35)
                      : Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isNext
                        ? Colors.white.withValues(alpha: 0.45)
                        : Colors.white.withValues(alpha: 0.1),
                  ),
                ),
                child: Text(
                  '${entry.key} ${_fmt(DateFormat('HH:mm').format(entry.value))}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isNext ? FontWeight.w700 : FontWeight.w500,
                    color: Colors.white.withValues(alpha: isNext ? 1.0 : 0.78),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
