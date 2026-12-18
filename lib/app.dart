import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/theme.dart';
import 'core/theme_store.dart';
import 'data/plate_repository.dart';
import 'search/plate_search.dart';
import 'ui/screens/home_shell.dart';
import 'ui/screens/splash_screen.dart';

/// App-wide dependencies, available through [AppScope.of].
class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.repo,
    required this.search,
    required this.themeMode,
    required super.child,
  });

  final PlateRepository repo;
  final PlateSearch search;
  final ValueNotifier<ThemeMode> themeMode;

  static AppScope of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!;

  @override
  bool updateShouldNotify(AppScope old) => false;
}

class PelakApp extends StatefulWidget {
  const PelakApp({super.key, required this.repo, required this.themeStore});

  final PlateRepository repo;
  final ThemeStore themeStore;

  @override
  State<PelakApp> createState() => _PelakAppState();
}

class _PelakAppState extends State<PelakApp> {
  late final _themeMode = ValueNotifier(widget.themeStore.load());
  late final _search = PlateSearch(widget.repo);

  @override
  void initState() {
    super.initState();
    _themeMode.addListener(() => widget.themeStore.save(_themeMode.value));
  }

  @override
  void dispose() {
    _themeMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      repo: widget.repo,
      search: _search,
      themeMode: _themeMode,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: _themeMode,
        builder: (context, mode, _) => MaterialApp(
          title: 'پلاک‌یاب',
          debugShowCheckedModeBanner: false,
          locale: const Locale('fa', 'IR'),
          supportedLocales: const [Locale('fa', 'IR')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: mode,
          home: const SplashGate(child: HomeShell()),
        ),
      ),
    );
  }
}
