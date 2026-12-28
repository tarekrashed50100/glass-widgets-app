import 'package:flutter/material.dart';

enum GlassPreset {
  liquid,
  clear,
  tinted,
  frostedDark,
}

enum WallpaperPreset {
  ocean,
  dusk,
  emerald,
  midnight,
}

class WidgetStyleConfig {
  final GlassPreset glassPreset;
  final WallpaperPreset wallpaperPreset;
  final double blurSigma;
  final double opacity;
  final double borderRadius;
  final Color accentColor;
  final bool use24Hour;
  final bool useArabicDigits;
  final int hijriOffsetDays;
  final int cityIndex;
  final bool isCelsius;

  const WidgetStyleConfig({
    this.glassPreset = GlassPreset.liquid,
    this.wallpaperPreset = WallpaperPreset.ocean,
    this.blurSigma = 22.0,
    this.opacity = 0.12,
    this.borderRadius = 22.0,
    this.accentColor = const Color(0xFF0386FB),
    this.use24Hour = false,
    this.useArabicDigits = false,
    this.hijriOffsetDays = 0,
    this.cityIndex = 0,
    this.isCelsius = true,
  });

  WidgetStyleConfig copyWith({
    GlassPreset? glassPreset,
    WallpaperPreset? wallpaperPreset,
    double? blurSigma,
    double? opacity,
    double? borderRadius,
    Color? accentColor,
    bool? use24Hour,
    bool? useArabicDigits,
    int? hijriOffsetDays,
    int? cityIndex,
    bool? isCelsius,
  }) {
    return WidgetStyleConfig(
      glassPreset: glassPreset ?? this.glassPreset,
      wallpaperPreset: wallpaperPreset ?? this.wallpaperPreset,
      blurSigma: blurSigma ?? this.blurSigma,
      opacity: opacity ?? this.opacity,
      borderRadius: borderRadius ?? this.borderRadius,
      accentColor: accentColor ?? this.accentColor,
      use24Hour: use24Hour ?? this.use24Hour,
      useArabicDigits: useArabicDigits ?? this.useArabicDigits,
      hijriOffsetDays: hijriOffsetDays ?? this.hijriOffsetDays,
      cityIndex: cityIndex ?? this.cityIndex,
      isCelsius: isCelsius ?? this.isCelsius,
    );
  }
}
