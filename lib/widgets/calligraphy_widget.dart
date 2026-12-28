import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import '../core/theme/glass_style.dart';
import '../data/cities_and_azkar.dart';
import 'glass_surface.dart';

class CalligraphyWidget extends StatelessWidget {
  final DateTime now;
  final WidgetStyleConfig style;

  const CalligraphyWidget({
    super.key,
    required this.now,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    final weekdayAr = AppData.arabicWeekdays[(now.weekday - 1).clamp(0, 6)];
    final hijri = HijriCalendar.fromDate(
      now.add(Duration(days: style.hijriOffsetDays)),
    );
    final hDay = style.useArabicDigits
        ? AppData.toArabicDigits('${hijri.hDay}')
        : '${hijri.hDay}';

    return GlassSurface(
      style: style,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'CALLIGRAPHY',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                  color: Colors.white.withValues(alpha: 0.72),
                ),
              ),
              Text(
                '$hDay ${hijri.longMonthName}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7DD3FC),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              weekdayAr,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w800,
                height: 1.2,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Hijri • Gregorian',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}
