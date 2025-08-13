import 'package:flutter/material.dart';

class ThemeNotifier extends ValueNotifier<bool> {
  ThemeNotifier() : super(false); // false = وضع فاتح

  void toggle() => value = !value;
}

final themeNotifier = ThemeNotifier();
// TODO Implement this library.