import 'package:flutter/material.dart';
import 'core/config/app_config.dart';
import 'core/theme/glass_style.dart';
import 'screens/home_screen.dart';
import 'services/home_widget_bridge.dart';
import 'services/settings_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HomeWidgetBridge.initialize();
  final settingsService = SettingsService();
  final initialConfig = await settingsService.load();

  runApp(GlassWidgetsApp(
    initialConfig: initialConfig,
    settingsService: settingsService,
  ));
}

class GlassWidgetsApp extends StatelessWidget {
  final WidgetStyleConfig initialConfig;
  final SettingsService settingsService;

  const GlassWidgetsApp({
    super.key,
    required this.initialConfig,
    required this.settingsService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: AppConfig.primaryBlue,
        useMaterial3: true,
      ),
      home: HomeScreen(
        initialConfig: initialConfig,
        settingsService: settingsService,
      ),
    );
  }
}
