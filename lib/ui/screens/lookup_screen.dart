import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app.dart';
import '../../core/persian.dart';
import '../../core/theme.dart';
import '../../data/plate_models.dart';
import '../widgets/common.dart';
import '../widgets/plate_visual.dart';
import '../widgets/theme_toggle.dart';
import 'plate_detail_screen.dart';

/// Quick lookup for use on the road: tap the two-digit code from the right
/// of a plate, optionally pick its letter, and see the city at once.
class LookupScreen extends StatefulWidget {
  const LookupScreen({super.key});

  @override
  State<LookupScreen> createState() => _LookupScreenState();
}

class _LookupScreenState extends State<LookupScreen> {
  static const _defaultLetters = [
    'ب',
    'ج',
    'د',
    'س',
    'ص',
    'ط',
    'ق',
    'ل',
    'م',
    'ن',
    'و',
    'ه',
    'ی',
  ];

  String _code = '';
  String? _letter;

  void _digit(String d) {
    if (_code.length >= 2) _code = '';
    setState(() {
      _code += d;
      _letter = null;
    });
  }

  void _backspace() {
    if (_code.isEmpty) return;
    setState(() {
      _code = _code.substring(0, _code.length - 1);
      _letter = null;
    });
  }

  void _clear() => setState(() {
    _code = '';
    _letter = null;
  });

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final ch = event.character;
    if (ch != null && RegExp(r'^[0-9]$').hasMatch(ch)) {
      _digit(ch);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      _backspace();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.of(context).repo;
    final plate = _code.length == 2 ? repo.byCode(_code) : null;
    final letters = plate?.cities.keys.toList() ?? _defaultLetters;

    return Focus(
      autofocus: true,
      onKeyEvent: _onKey,
      child: Centered(
        maxWidth: 460,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          children: [
            const Row(
              children: [
                Expanded(child: _Brand()),
                ThemeToggle(),
              ],
            ),
            const SizedBox(height: 14),
            PlateVisual(code: _code, letter: _letter ?? '–', asInput: true),
            const SizedBox(height: 12),
            _Result(code: _code, plate: plate, letter: _letter),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: letters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final l = letters[i];
                  return Pill(
                    label: l,
                    fontSize: 18,
                    selected: _letter == l,
                    onTap: plate == null
                        ? null
                        : () =>
                              setState(() => _letter = _letter == l ? null : l),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            _Keypad(onDigit: _digit, onBackspace: _backspace, onClear: _clear),
          ],
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: t.accent, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          'پلاک‌یاب',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: t.ink,
          ),
        ),
      ],
    );
  }
}

/// The matched city for the typed code and letter.
class _Result extends StatelessWidget {
  const _Result({
    required this.code,
    required this.plate,
    required this.letter,
  });

  final String code;
  final PlateCode? plate;
  final String? letter;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    final p = plate;
    final city = letter == null ? null : p?.cities[letter];

    final String title;
    final String? subtitle;
    final String? hint;
    if (code.length < 2) {
      title = 'کد رو وارد کن';
      subtitle = null;
      hint = 'همون عدد دو رقمی کنار «ایران»';
    } else if (p == null) {
      title = 'کد ${toFa(code)} رو پیدا نکردم';
      subtitle = null;
      hint = 'این کد تو فهرست نیست';
    } else {
      title = city ?? p.primaryCity;
      subtitle = 'استان ${p.province}';
      hint = city == null && p.groups.length > 1
          ? 'برای شهر دقیق، حرف پلاک رو هم بزن'
          : null;
    }
    final found = p != null;

    return Material(
      color: t.surface,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: p == null
            ? null
            : () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      PlateDetailScreen(plate: p, initialLetter: letter),
                ),
              ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          child: SizedBox(
            height: 76,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: found ? 28 : 18,
                          fontWeight: FontWeight.w800,
                          height: 1.3,
                          color: found ? t.ink : t.muted,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: t.accent,
                          ),
                        ),
                      if (hint != null)
                        Text(
                          hint,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12.5, color: t.muted),
                        ),
                    ],
                  ),
                ),
                if (found) Icon(Icons.arrow_back_rounded, color: t.muted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Keypad extends StatelessWidget {
  const _Keypad({
    required this.onDigit,
    required this.onBackspace,
    required this.onClear,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;

    Widget key(Widget child, VoidCallback onTap, {bool quiet = false}) {
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: SizedBox(
            height: 58,
            child: Material(
              color: quiet ? Colors.transparent : t.surface,
              borderRadius: BorderRadius.circular(22),
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () {
                  HapticFeedback.selectionClick();
                  onTap();
                },
                child: Center(child: child),
              ),
            ),
          ),
        ),
      );
    }

    Widget digit(String d) => key(
      Text(
        toFa(d),
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w500,
          color: t.ink,
        ),
      ),
      () => onDigit(d),
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          for (final row in const [
            ['1', '2', '3'],
            ['4', '5', '6'],
            ['7', '8', '9'],
          ])
            Row(children: [for (final d in row) digit(d)]),
          Row(
            children: [
              key(
                Icon(Icons.close_rounded, color: t.muted),
                onClear,
                quiet: true,
              ),
              digit('0'),
              key(
                Icon(Icons.backspace_outlined, color: t.muted),
                onBackspace,
                quiet: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
