import 'package:flutter/material.dart';

import '../../app.dart';
import 'common.dart';

/// Switches between light and dark mode.
class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = AppScope.of(context).themeMode;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return RoundButton(
      tooltip: dark ? 'حالت روشن' : 'حالت تاریک',
      icon: dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
      onTap: () => mode.value = dark ? ThemeMode.light : ThemeMode.dark,
    );
  }
}
