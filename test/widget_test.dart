import 'package:flutter_test/flutter_test.dart';
import 'package:glass_widgets_app/core/theme/glass_style.dart';
import 'package:glass_widgets_app/data/cities_and_azkar.dart';
import 'package:glass_widgets_app/main.dart';
import 'package:glass_widgets_app/services/prayer_service.dart';
import 'package:glass_widgets_app/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('PrayerService calculates 6 daily prayers and next prayer countdown', () {
    final city = AppData.cities.first;
    final snapshot = PrayerService.calculateForCity(city, DateTime(2026, 12, 28, 12, 0));
    expect(snapshot.allTimes.length, 6);
    expect(snapshot.remaining.isNegative, isFalse);
  });

  testWidgets('GlassWidgetsApp renders widgets and switches to Customize tab', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService();

    await tester.pumpWidget(
      GlassWidgetsApp(
        initialConfig: const WidgetStyleConfig(),
        settingsService: settings,
      ),
    );
    await tester.pump();

    expect(find.text('CLOCK'), findsOneWidget);
    expect(find.text('NEXT PRAYER'), findsOneWidget);
    expect(find.text('CALLIGRAPHY'), findsOneWidget);

    await tester.tap(find.text('Customize'));
    await tester.pump();

    expect(find.text('Glass Style'), findsOneWidget);
    expect(find.text('Wallpaper Backdrop'), findsOneWidget);
  });
}
