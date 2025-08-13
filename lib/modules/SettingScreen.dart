import 'package:flutter/material.dart';
import 'theme_notifier.dart'; // ملف النوتيفاير اللي راح تنشئه

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        ValueListenableBuilder<bool>(
          valueListenable: themeNotifier,
          builder: (context, isDarkMode, child) {
            return SwitchListTile(
              title: Text('النمط الغامق'),
              subtitle: Text(isDarkMode ? 'مفعل' : 'غير مفعل'),
              value: isDarkMode,
              onChanged: (bool value) {
                themeNotifier.value = value; // هنا تغيّر الثيم
              },
              secondary: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            );
          },
        ),
      ],
    );
  }
}
