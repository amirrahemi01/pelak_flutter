import 'package:flutter/material.dart';

import 'app.dart';
import 'core/theme_store.dart';
import 'data/plate_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = await PlateRepository.load();
  final store = await ThemeStore.open();
  runApp(PelakApp(repo: repo, themeStore: store));
}
