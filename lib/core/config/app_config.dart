import 'package:flutter/material.dart';

/// Central application branding & configuration.
/// Change [appName], [appTagline], and [iOSAppGroupId] here when rebranding.
class AppConfig {
  AppConfig._();

  static const String appName = 'GlassWidgets';
  static const String appNameAr = 'ويدجت الزجاج';
  static const String appTagline = 'Liquid Glass Widgets';
  static const String appVersion = '1.0.0';

  // Native Home Widget identifiers (update to match your future bundle ID)
  static const String iOSAppGroupId = 'group.com.example.glasswidgets';
  static const String androidWidgetProviderName = 'GlassWidgetProvider';

  // Core Glassify-inspired palette
  static const Color bgTop = Color(0xFF141A36);
  static const Color bgMid = Color(0xFF0B1020);
  static const Color bgBottom = Color(0xFF070A16);
  static const Color primaryBlue = Color(0xFF0386FB);
  static const Color cyanAccent = Color(0xFF22D3EE);
  static const Color inkPrimary = Color(0xFFF3F5FF);
  static const Color inkSecondary = Color(0xFFB4B9CF);
  static const Color inkMuted = Color(0xFF858CA8);
}
