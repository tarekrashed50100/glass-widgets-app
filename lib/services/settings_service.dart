import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme/glass_style.dart';

class SettingsService {
  static const _kGlassPreset = 'glass_preset';
  static const _kWallpaperPreset = 'wallpaper_preset';
  static const _kBlurSigma = 'blur_sigma';
  static const _kOpacity = 'opacity';
  static const _kBorderRadius = 'border_radius';
  static const _kAccentColor = 'accent_color';
  static const _kUse24Hour = 'use_24h';
  static const _kUseArabicDigits = 'use_arabic_digits';
  static const _kHijriOffset = 'hijri_offset';
  static const _kCityIndex = 'city_index';
  static const _kIsCelsius = 'is_celsius';

  Future<WidgetStyleConfig> load() async {
    final prefs = await SharedPreferences.getInstance();
    final glassIdx = prefs.getInt(_kGlassPreset) ?? 0;
    final wallIdx = prefs.getInt(_kWallpaperPreset) ?? 0;

    return WidgetStyleConfig(
      glassPreset: GlassPreset.values[glassIdx.clamp(0, GlassPreset.values.length - 1)],
      wallpaperPreset: WallpaperPreset.values[wallIdx.clamp(0, WallpaperPreset.values.length - 1)],
      blurSigma: prefs.getDouble(_kBlurSigma) ?? 22.0,
      opacity: prefs.getDouble(_kOpacity) ?? 0.12,
      borderRadius: prefs.getDouble(_kBorderRadius) ?? 22.0,
      accentColor: Color(prefs.getInt(_kAccentColor) ?? 0xFF0386FB),
      use24Hour: prefs.getBool(_kUse24Hour) ?? false,
      useArabicDigits: prefs.getBool(_kUseArabicDigits) ?? false,
      hijriOffsetDays: prefs.getInt(_kHijriOffset) ?? 0,
      cityIndex: prefs.getInt(_kCityIndex) ?? 0,
      isCelsius: prefs.getBool(_kIsCelsius) ?? true,
    );
  }

  Future<void> save(WidgetStyleConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kGlassPreset, config.glassPreset.index);
    await prefs.setInt(_kWallpaperPreset, config.wallpaperPreset.index);
    await prefs.setDouble(_kBlurSigma, config.blurSigma);
    await prefs.setDouble(_kOpacity, config.opacity);
    await prefs.setDouble(_kBorderRadius, config.borderRadius);
    await prefs.setInt(_kAccentColor, config.accentColor.toARGB32());
    await prefs.setBool(_kUse24Hour, config.use24Hour);
    await prefs.setBool(_kUseArabicDigits, config.useArabicDigits);
    await prefs.setInt(_kHijriOffset, config.hijriOffsetDays);
    await prefs.setInt(_kCityIndex, config.cityIndex);
    await prefs.setBool(_kIsCelsius, config.isCelsius);
  }
}
