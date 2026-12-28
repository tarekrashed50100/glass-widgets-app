import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import '../core/theme/glass_style.dart';
import '../data/cities_and_azkar.dart';
import 'glass_surface.dart';

class ClockCalendarWidget extends StatelessWidget {
  final DateTime now;
  final WidgetStyleConfig style;

  const ClockCalendarWidget({
    super.key,
    required this.now,
    required this.style,
  });

  String _fmt(String value) =>
      style.useArabicDigits ? AppData.toArabicDigits(value) : value;

  @override
  Widget build(BuildContext context) {
    final timePattern = style.use24Hour ? 'HH:mm' : 'hh:mm';
    final timeStr = _fmt(DateFormat(timePattern).format(now));
    final period = style.use24Hour ? '24H' : DateFormat('a').format(now);
    final gregStr = _fmt(DateFormat('EEE, MMM d').format(now));

    final adjustedDate = now.add(Duration(days: style.hijriOffsetDays));
    final hijri = HijriCalendar.fromDate(adjustedDate);
    final hijriStr = _fmt('${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear}');

    return GlassSurface(
      style: style,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'CLOCK',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: Colors.white.withValues(alpha: 0.72),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  period,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            timeStr,
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.0,
              height: 1.05,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            gregStr,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            hijriStr,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: style.accentColor == const Color(0xFF0386FB)
                  ? const Color(0xFF7DD3FC)
                  : Colors.white.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }
}
