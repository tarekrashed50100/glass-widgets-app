import 'package:adhan/adhan.dart';
import '../data/cities_and_azkar.dart';

class PrayerSnapshot {
  final Prayer nextPrayer;
  final String nextPrayerNameAr;
  final String nextPrayerNameEn;
  final DateTime nextPrayerTime;
  final Duration remaining;
  final Map<String, DateTime> allTimes;

  const PrayerSnapshot({
    required this.nextPrayer,
    required this.nextPrayerNameAr,
    required this.nextPrayerNameEn,
    required this.nextPrayerTime,
    required this.remaining,
    required this.allTimes,
  });
}

class PrayerService {
  PrayerService._();

  static PrayerSnapshot calculateForCity(CityPreset city, DateTime now) {
    final coordinates = Coordinates(city.latitude, city.longitude);
    final date = DateComponents.from(now);
    final prayerTimes = PrayerTimes(coordinates, date, city.calculationParams);

    Prayer next = prayerTimes.nextPrayerByDateTime(now);
    DateTime? nextTime = prayerTimes.timeForPrayer(next);

    if (next == Prayer.none || nextTime == null) {
      final tomorrow = now.add(const Duration(days: 1));
      final tomorrowTimes = PrayerTimes(
        coordinates,
        DateComponents.from(tomorrow),
        city.calculationParams,
      );
      next = Prayer.fajr;
      nextTime = tomorrowTimes.fajr;
    }

    final remaining = nextTime.difference(now);
    final safeRemaining = remaining.isNegative ? Duration.zero : remaining;

    return PrayerSnapshot(
      nextPrayer: next,
      nextPrayerNameAr: _nameAr(next),
      nextPrayerNameEn: _nameEn(next),
      nextPrayerTime: nextTime,
      remaining: safeRemaining,
      allTimes: {
        'Fajr': prayerTimes.fajr,
        'Sunrise': prayerTimes.sunrise,
        'Dhuhr': prayerTimes.dhuhr,
        'Asr': prayerTimes.asr,
        'Maghrib': prayerTimes.maghrib,
        'Isha': prayerTimes.isha,
      },
    );
  }

  static String _nameAr(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return 'الفجر';
      case Prayer.sunrise:
        return 'الشروق';
      case Prayer.dhuhr:
        return 'الظهر';
      case Prayer.asr:
        return 'العصر';
      case Prayer.maghrib:
        return 'المغرب';
      case Prayer.isha:
        return 'العشاء';
      case Prayer.none:
        return 'الفجر';
    }
  }

  static String _nameEn(Prayer prayer) {
    switch (prayer) {
      case Prayer.fajr:
        return 'Fajr';
      case Prayer.sunrise:
        return 'Sunrise';
      case Prayer.dhuhr:
        return 'Dhuhr';
      case Prayer.asr:
        return 'Asr';
      case Prayer.maghrib:
        return 'Maghrib';
      case Prayer.isha:
        return 'Isha';
      case Prayer.none:
        return 'Fajr';
    }
  }
}
