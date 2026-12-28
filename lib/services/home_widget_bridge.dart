import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import '../core/config/app_config.dart';

/// Bridges Flutter widget data & styling to native Android AppWidgetProvider / iOS WidgetKit.
class HomeWidgetBridge {
  HomeWidgetBridge._();

  static Future<void> initialize() async {
    if (kIsWeb) return;
    try {
      await HomeWidget.setAppGroupId(AppConfig.iOSAppGroupId);
    } catch (_) {
      // Safe fallback when running on desktop/test environments without native channels
    }
  }

  static Future<bool> syncWidgetData({
    required String timeText,
    required String hijriDate,
    required String cityName,
    required String temperature,
    required String nextPrayerName,
    required String nextPrayerTime,
    required String zikrText,
    required String glassMode,
  }) async {
    if (kIsWeb) return false;
    try {
      await Future.wait([
        HomeWidget.saveWidgetData<String>('time_text', timeText),
        HomeWidget.saveWidgetData<String>('hijri_date', hijriDate),
        HomeWidget.saveWidgetData<String>('city_name', cityName),
        HomeWidget.saveWidgetData<String>('temperature', temperature),
        HomeWidget.saveWidgetData<String>('next_prayer_name', nextPrayerName),
        HomeWidget.saveWidgetData<String>('next_prayer_time', nextPrayerTime),
        HomeWidget.saveWidgetData<String>('zikr_text', zikrText),
        HomeWidget.saveWidgetData<String>('glass_mode', glassMode),
      ]);
      await HomeWidget.updateWidget(
        androidName: AppConfig.androidWidgetProviderName,
        iOSName: AppConfig.androidWidgetProviderName,
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}
