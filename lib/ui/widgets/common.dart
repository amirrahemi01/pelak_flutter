import 'package:flutter/material.dart';

import '../../core/persian.dart';
import '../../core/theme.dart';
import '../../search/plate_search.dart';
import '../screens/plate_detail_screen.dart';

/// Centers [child] in a column no wider than [maxWidth], for web and tablets.
class Centered extends StatelessWidget {
  const Centered({super.key, required this.child, this.maxWidth = 640});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}

/// Large screen title with an optional trailing widget.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              height: 1.3,
              color: context.tones.ink,
            ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// Round, borderless icon button on a tonal surface.
class RoundButton extends StatelessWidget {
  const RoundButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    return Tooltip(
      message: tooltip ?? '',
      child: Material(
        color: t.surface,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(icon, size: 22, color: t.ink),
          ),
        ),
      ),
    );
  }
}

/// A result row: big code numeral, city, province and matched letters.
class HitTile extends StatelessWidget {
  const HitTile({super.key, required this.hit});

  final SearchHit hit;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    final plate = hit.plate;
    final String sub;
    if (hit.letters.isNotEmpty) {
      sub = 'حرف ${hit.letters.join('، ')}';
    } else if (plate.groups.length > 1 && hit.city == null) {
      sub = '${toFa(plate.groups.length)} شهر';
    } else {
      sub = '${toFa(plate.cities.length)} حرف';
    }
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => PlateDetailScreen(
            plate: plate,
            initialLetter: hit.letters.isEmpty ? null : hit.letters.first,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
        child: Row(
          children: [
            SizedBox(
              width: 72,
              child: Text(
                toFa(plate.code),
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                  color: t.accent,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hit.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: t.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${plate.province} · $sub',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: t.muted),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_back_rounded, size: 20, color: t.muted),
          ],
        ),
      ),
    );
  }
}

/// Rounded pill used for letters, filters and quick links.
class Pill extends StatelessWidget {
  const Pill({
    super.key,
    required this.label,
    required this.onTap,
    this.selected = false,
    this.fontSize = 14,
  });

  final String label;
  final VoidCallback? onTap;
  final bool selected;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    return Material(
      color: selected ? t.accent : t.surface,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          child: Text(
            label,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected
                  ? Colors.white
                  : (onTap == null ? t.muted : t.ink),
            ),
          ),
        ),
      ),
    );
  }
}
