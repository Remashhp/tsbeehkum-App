import 'package:flutter/material.dart';
import 'modules/homeLayout.dart';
import 'modules/splashScreen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'modules/SettingScreen.dart'; // ملف صفحة الإعداداتimport 'setting_screen.dart'; // ملف صفحة الإعدادات
// اضفنا هنا
import 'modules/theme_notifier.dart'; // ملف النوتيفاير اللي راح تنشئه

void main() {
  runApp(ValueListenableBuilder<bool>(
    valueListenable: themeNotifier,
    builder: (context, isDarkMode, child) {
      return MaterialApp(
        locale: const Locale('ar'), // اللغة العربية
        supportedLocales: const [
          Locale('ar'),
        ],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          );
        },
        home: homeLayout(), // صفحتك الرئيسية
      );
    },
  ));
}
