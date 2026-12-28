# GlassWidgets (Flutter — Android & iOS)

تطبيق ويدجت زجاجية (Liquid & Frosted Glass Widgets) مبني بـ Flutter، يشمل:
- ساعة حية (12/24 ساعة + أرقام عربية/إنجليزية) + التاريخ الميلادي والهجري (مع تعديل الهجري ±2 يوم).
- طقس المدن مع التبديل بين °C و °F.
- مواقيت الصلاة الفلكية (تعمل بدون إنترنت عبر `adhan`) مع عد تنازلي حي للصلاة القادمة.
- ويدجت الخط العربي لأيام الأسبوع والشهر الهجري.
- ويدجت الأذكار والقرآن والحديث مع التبديل بالضغط.
- محرر تخصيص فوري للزجاج (Liquid / Clear / Tinted / Frosted Dark)، الضبابية، الشفافية، استدارة الحواف، والألوان.
- جسر ربط (`HomeWidgetBridge`) لمزامنة البيانات مع الويدجت الأصلية على Android & iOS.

## طريقة تغيير اسم التطبيق مستقبلاً (Rebranding)
1. **الاسم داخل التطبيق والـ AppGroup:** عدّل الثوابت في `lib/core/config/app_config.dart`.
2. **اسم العرض والـ Package ID على Android:**
   - عدّل `android:label` في `android/app/src/main/AndroidManifest.xml`.
   - عدّل `applicationId` في `android/app/build.gradle.kts`.
3. **اسم العرض والـ Bundle ID على iOS:**
   - عدّل `CFBundleDisplayName` في `ios/Runner/Info.plist` و `PRODUCT_BUNDLE_IDENTIFIER` في Xcode.
