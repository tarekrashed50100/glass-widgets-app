import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../core/config/app_config.dart';
import '../core/theme/glass_style.dart';
import '../data/cities_and_azkar.dart';
import '../services/home_widget_bridge.dart';
import '../services/prayer_service.dart';
import '../services/settings_service.dart';
import '../widgets/azkar_widget.dart';
import '../widgets/calligraphy_widget.dart';
import '../widgets/clock_calendar_widget.dart';
import '../widgets/prayer_widget.dart';
import '../widgets/wallpaper_backdrop.dart';
import '../widgets/weather_widget.dart';

class HomeScreen extends StatefulWidget {
  final WidgetStyleConfig initialConfig;
  final SettingsService settingsService;

  const HomeScreen({
    super.key,
    required this.initialConfig,
    required this.settingsService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late WidgetStyleConfig _config;
  late Timer _ticker;
  DateTime _now = DateTime.now();
  int _tabIndex = 0;
  int _azkarIndex = 0;
  bool _isArabicUi = false;

  @override
  void initState() {
    super.initState();
    _config = widget.initialConfig;
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() => _now = DateTime.now());
      }
    });
  }

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  void _updateConfig(WidgetStyleConfig next) {
    setState(() => _config = next);
    widget.settingsService.save(next);
  }

  Future<void> _syncToHomeScreen() async {
    final city = AppData.cities[_config.cityIndex.clamp(0, AppData.cities.length - 1)];
    final prayer = PrayerService.calculateForCity(city, _now);
    final hijri = HijriCalendar.fromDate(_now.add(Duration(days: _config.hijriOffsetDays)));
    final zikr = AppData.azkar[_azkarIndex];

    await HomeWidgetBridge.syncWidgetData(
      timeText: DateFormat(_config.use24Hour ? 'HH:mm' : 'hh:mm a').format(_now),
      hijriDate: '${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear}',
      cityName: city.nameEn,
      temperature: '${city.tempC}°C',
      nextPrayerName: prayer.nextPrayerNameEn,
      nextPrayerTime: DateFormat('hh:mm a').format(prayer.nextPrayerTime),
      zikrText: zikr.arabic,
      glassMode: _config.glassPreset.name,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isArabicUi
              ? 'تمت مزامنة بيانات الويدجت مع الشاشة الرئيسية'
              : 'Widget data synced for home screen bridge',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final city = AppData.cities[_config.cityIndex.clamp(0, AppData.cities.length - 1)];
    final prayer = PrayerService.calculateForCity(city, _now);
    final zikr = AppData.azkar[_azkarIndex];

    return Directionality(
      textDirection: _isArabicUi ? TextDirection.rtl : TextDirection.ltr,
      child: WallpaperBackdrop(
        preset: _config.wallpaperPreset,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isArabicUi ? AppConfig.appNameAr : AppConfig.appName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                    color: Colors.white,
                  ),
                ),
                Text(
                  AppConfig.appTagline,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: _isArabicUi ? 'English' : 'العربية',
                onPressed: () => setState(() => _isArabicUi = !_isArabicUi),
                icon: const Icon(Icons.translate_rounded, color: Colors.white),
              ),
              IconButton(
                tooltip: _isArabicUi ? 'مزامنة الويدجت' : 'Sync Home Widget',
                onPressed: _syncToHomeScreen,
                icon: const Icon(Icons.widgets_rounded, color: Colors.white),
              ),
            ],
          ),
          body: IndexedStack(
            index: _tabIndex,
            children: [
              _buildGalleryTab(city, prayer, zikr),
              _buildCustomizerTab(),
              _buildSettingsTab(city),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tabIndex,
            backgroundColor: const Color(0xFF0B1020).withValues(alpha: 0.85),
            indicatorColor: _config.accentColor.withValues(alpha: 0.28),
            onDestinationSelected: (i) => setState(() => _tabIndex = i),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.grid_view_rounded),
                label: _isArabicUi ? 'الويدجت' : 'Widgets',
              ),
              NavigationDestination(
                icon: const Icon(Icons.tune_rounded),
                label: _isArabicUi ? 'التخصيص' : 'Customize',
              ),
              NavigationDestination(
                icon: const Icon(Icons.settings_rounded),
                label: _isArabicUi ? 'الإعدادات' : 'Settings',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGalleryTab(
    CityPreset city,
    PrayerSnapshot prayer,
    AzkarItem zikr,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: ClockCalendarWidget(now: _now, style: _config),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: WeatherWidget(
                city: city,
                style: _config,
                onCycleCity: () {
                  final nextCity = (_config.cityIndex + 1) % AppData.cities.length;
                  _updateConfig(_config.copyWith(cityIndex: nextCity));
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        CalligraphyWidget(now: _now, style: _config),
        const SizedBox(height: 12),
        PrayerWidget(snapshot: prayer, style: _config),
        const SizedBox(height: 12),
        AzkarWidget(
          item: zikr,
          style: _config,
          onNext: () => setState(
            () => _azkarIndex = (_azkarIndex + 1) % AppData.azkar.length,
          ),
        ),
      ],
    );
  }

  Widget _buildCustomizerTab() {
    const accents = [
      Color(0xFF0386FB),
      Color(0xFF22D3EE),
      Color(0xFF5BE3A1),
      Color(0xFFF5B20B),
      Color(0xFFEC4899),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        _sectionCard(
          title: _isArabicUi ? 'نمط الزجاج' : 'Glass Style',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: GlassPreset.values.map((preset) {
              final selected = _config.glassPreset == preset;
              return ChoiceChip(
                label: Text(preset.name.toUpperCase()),
                selected: selected,
                onSelected: (_) => _updateConfig(_config.copyWith(glassPreset: preset)),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),
        _sectionCard(
          title: _isArabicUi ? 'خلفية المعاينة' : 'Wallpaper Backdrop',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: WallpaperPreset.values.map((wall) {
              final selected = _config.wallpaperPreset == wall;
              return ChoiceChip(
                label: Text(wall.name.toUpperCase()),
                selected: selected,
                onSelected: (_) => _updateConfig(_config.copyWith(wallpaperPreset: wall)),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),
        _sectionCard(
          title: _isArabicUi ? 'الضبابية والشفافية والحواف' : 'Blur, Opacity & Radius',
          child: Column(
            children: [
              _sliderRow(
                label: _isArabicUi ? 'الضبابية' : 'Blur',
                value: _config.blurSigma,
                min: 4,
                max: 36,
                onChanged: (v) => _updateConfig(_config.copyWith(blurSigma: v)),
              ),
              _sliderRow(
                label: _isArabicUi ? 'الشفافية' : 'Opacity',
                value: _config.opacity,
                min: 0.04,
                max: 0.35,
                onChanged: (v) => _updateConfig(_config.copyWith(opacity: v)),
              ),
              _sliderRow(
                label: _isArabicUi ? 'استدارة الحواف' : 'Radius',
                value: _config.borderRadius,
                min: 10,
                max: 32,
                onChanged: (v) => _updateConfig(_config.copyWith(borderRadius: v)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _sectionCard(
          title: _isArabicUi ? 'اللون المميز' : 'Accent Tint',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: accents.map((c) {
              final selected = _config.accentColor.toARGB32() == c.toARGB32();
              return GestureDetector(
                onTap: () => _updateConfig(_config.copyWith(accentColor: c)),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? Colors.white : Colors.white24,
                      width: selected ? 3 : 1,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsTab(CityPreset currentCity) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        _sectionCard(
          title: _isArabicUi ? 'المدينة ومواقيت الصلاة' : 'City & Prayer Location',
          child: DropdownButtonFormField<int>(
            initialValue: _config.cityIndex,
            dropdownColor: const Color(0xFF141A36),
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: List.generate(AppData.cities.length, (i) {
              final c = AppData.cities[i];
              return DropdownMenuItem(
                value: i,
                child: Text('${c.nameEn} (${c.nameAr})'),
              );
            }),
            onChanged: (idx) {
              if (idx != null) {
                _updateConfig(_config.copyWith(cityIndex: idx));
              }
            },
          ),
        ),
        const SizedBox(height: 12),
        _sectionCard(
          title: _isArabicUi ? 'تنسيق الوقت والتقويم' : 'Time & Calendar Format',
          child: Column(
            children: [
              SwitchListTile(
                title: Text(_isArabicUi ? 'نظام 24 ساعة' : '24-Hour Clock', style: const TextStyle(color: Colors.white)),
                value: _config.use24Hour,
                onChanged: (v) => _updateConfig(_config.copyWith(use24Hour: v)),
              ),
              SwitchListTile(
                title: Text(_isArabicUi ? 'الأرقام العربية (١٢٣)' : 'Arabic Numerals (١٢٣)', style: const TextStyle(color: Colors.white)),
                value: _config.useArabicDigits,
                onChanged: (v) => _updateConfig(_config.copyWith(useArabicDigits: v)),
              ),
              SwitchListTile(
                title: Text(_isArabicUi ? 'وحدة الحرارة مئوية (°C)' : 'Celsius (°C)', style: const TextStyle(color: Colors.white)),
                value: _config.isCelsius,
                onChanged: (v) => _updateConfig(_config.copyWith(isCelsius: v)),
              ),
              ListTile(
                title: Text(_isArabicUi ? 'تعديل التاريخ الهجري' : 'Hijri Date Offset', style: const TextStyle(color: Colors.white)),
                subtitle: Text(
                  '${_config.hijriOffsetDays >= 0 ? '+' : ''}${_config.hijriOffsetDays} days',
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, color: Colors.white),
                      onPressed: _config.hijriOffsetDays > -2
                          ? () => _updateConfig(_config.copyWith(hijriOffsetDays: _config.hijriOffsetDays - 1))
                          : null,
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                      onPressed: _config.hijriOffsetDays < 2
                          ? () => _updateConfig(_config.copyWith(hijriOffsetDays: _config.hijriOffsetDays + 1))
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Material(
      color: const Color(0xFF0B1020).withValues(alpha: 0.72),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  Widget _sliderRow({
    required String label,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 76,
          child: Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        ),
        Expanded(
          child: Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            activeColor: _config.accentColor,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
