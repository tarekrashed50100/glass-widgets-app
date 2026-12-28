import 'package:adhan/adhan.dart';

class CityPreset {
  final String nameEn;
  final String nameAr;
  final double latitude;
  final double longitude;
  final int tempC;
  final int highC;
  final int lowC;
  final String conditionEn;
  final String conditionAr;
  final CalculationParameters calculationParams;

  const CityPreset({
    required this.nameEn,
    required this.nameAr,
    required this.latitude,
    required this.longitude,
    required this.tempC,
    required this.highC,
    required this.lowC,
    required this.conditionEn,
    required this.conditionAr,
    required this.calculationParams,
  });
}

class AzkarItem {
  final String categoryAr;
  final String categoryEn;
  final String arabic;
  final String english;
  final String reference;

  const AzkarItem({
    required this.categoryAr,
    required this.categoryEn,
    required this.arabic,
    required this.english,
    required this.reference,
  });
}

class AppData {
  AppData._();

  static final List<CityPreset> cities = [
    CityPreset(
      nameEn: 'Cairo',
      nameAr: 'القاهرة',
      latitude: 30.0444,
      longitude: 31.2357,
      tempC: 21,
      highC: 23,
      lowC: 12,
      conditionEn: 'Sunny & Clear',
      conditionAr: 'مشمس وصافٍ',
      calculationParams: CalculationMethod.egyptian.getParameters(),
    ),
    CityPreset(
      nameEn: 'Makkah',
      nameAr: 'مكة المكرمة',
      latitude: 21.4225,
      longitude: 39.8262,
      tempC: 29,
      highC: 32,
      lowC: 21,
      conditionEn: 'Clear Sky',
      conditionAr: 'سماء صافية',
      calculationParams: CalculationMethod.umm_al_qura.getParameters(),
    ),
    CityPreset(
      nameEn: 'Dubai',
      nameAr: 'دبي',
      latitude: 25.2048,
      longitude: 55.2708,
      tempC: 26,
      highC: 28,
      lowC: 18,
      conditionEn: 'Light Breeze',
      conditionAr: 'نسيم لطيف',
      calculationParams: CalculationMethod.dubai.getParameters(),
    ),
    CityPreset(
      nameEn: 'Riyadh',
      nameAr: 'الرياض',
      latitude: 24.7136,
      longitude: 46.6753,
      tempC: 22,
      highC: 25,
      lowC: 11,
      conditionEn: 'Clear',
      conditionAr: 'صحو',
      calculationParams: CalculationMethod.umm_al_qura.getParameters(),
    ),
    CityPreset(
      nameEn: 'Istanbul',
      nameAr: 'إسطنبول',
      latitude: 41.0082,
      longitude: 28.9784,
      tempC: 11,
      highC: 13,
      lowC: 6,
      conditionEn: 'Partly Cloudy',
      conditionAr: 'غائم جزئياً',
      calculationParams: CalculationMethod.turkey.getParameters(),
    ),
    CityPreset(
      nameEn: 'London',
      nameAr: 'لندن',
      latitude: 51.5072,
      longitude: -0.1276,
      tempC: 8,
      highC: 10,
      lowC: 4,
      conditionEn: 'Cool & Crisp',
      conditionAr: 'بارد ومنعش',
      calculationParams: CalculationMethod.muslim_world_league.getParameters(),
    ),
  ];

  static const List<AzkarItem> azkar = [
    AzkarItem(
      categoryAr: 'أذكار',
      categoryEn: 'Remembrance',
      arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ',
      english: 'Glory be to Allah and praise Him, Glory be to Allah the Supreme.',
      reference: 'صحيح البخاري',
    ),
    AzkarItem(
      categoryAr: 'قرآن كريم',
      categoryEn: 'Quran',
      arabic: 'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
      english: 'Verily, in the remembrance of Allah do hearts find rest.',
      reference: 'سورة الرعد: 28',
    ),
    AzkarItem(
      categoryAr: 'أذكار الصباح والمساء',
      categoryEn: 'Daily Protection',
      arabic: 'حَسْبِيَ اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ عَلَيْهِ تَوَكَّلْتُ وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ',
      english: 'Allah is sufficient for me; there is no deity except Him. On Him I have relied.',
      reference: 'سورة التوبة: 129',
    ),
    AzkarItem(
      categoryAr: 'حديث شريف',
      categoryEn: 'Hadith',
      arabic: 'أَحَبُّ الْأَعْمَالِ إِلَى اللَّهِ أَدْوَمُهَا وَإِنْ قَلَّ',
      english: 'The most beloved deeds to Allah are those done consistently, even if small.',
      reference: 'متفق عليه',
    ),
    AzkarItem(
      categoryAr: 'دعاء',
      categoryEn: 'Dua',
      arabic: 'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
      english: 'Our Lord, give us good in this world and good in the Hereafter, and protect us from the Fire.',
      reference: 'سورة البقرة: 201',
    ),
  ];

  static const List<String> arabicWeekdays = [
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];

  static String toArabicDigits(String input) {
    const western = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const eastern = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    var out = input;
    for (var i = 0; i < western.length; i++) {
      out = out.replaceAll(western[i], eastern[i]);
    }
    return out;
  }
}
