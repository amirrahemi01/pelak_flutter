import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme.dart';
import 'about_screen.dart';
import 'lookup_screen.dart';
import 'provinces_screen.dart';
import 'search_screen.dart';

/// Floating pill navigation on phones, a slim rail on wide screens.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _pages = [
    LookupScreen(),
    SearchScreen(),
    ProvincesScreen(),
    AboutScreen(),
  ];
  static const _items = [
    (Icons.dialpad_rounded, 'پلاک'),
    (Icons.search_rounded, 'جستجو'),
    (Icons.grid_view_rounded, 'استان‌ها'),
    (Icons.info_outline_rounded, 'درباره'),
  ];

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;
    final body = IndexedStack(index: _index, children: _pages);
    final nav = _NavBar(
      index: _index,
      items: _items,
      vertical: wide,
      onSelect: (i) => setState(() => _index = i),
    );
    final dark = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: wide
              ? Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Center(child: nav),
                    ),
                    Expanded(child: body),
                  ],
                )
              : body,
        ),
        bottomNavigationBar: wide
            ? null
            : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                  child: nav,
                ),
              ),
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar({
    required this.index,
    required this.items,
    required this.onSelect,
    required this.vertical,
  });

  final int index;
  final List<(IconData, String)> items;
  final ValueChanged<int> onSelect;
  final bool vertical;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    final children = [
      for (var i = 0; i < items.length; i++)
        _NavItem(
          icon: items[i].$1,
          label: items[i].$2,
          selected: i == index,
          onTap: () => onSelect(i),
        ),
    ];
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: vertical
          ? Column(mainAxisSize: MainAxisSize.min, children: children)
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: children,
            ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Tooltip(
        message: label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            width: 64,
            height: 48,
            decoration: BoxDecoration(
              color: selected ? t.accent : Colors.transparent,
              borderRadius: BorderRadius.circular(26),
            ),
            child: Icon(
              icon,
              size: 24,
              color: selected ? Colors.white : t.muted,
            ),
          ),
        ),
      ),
    );
  }
}
