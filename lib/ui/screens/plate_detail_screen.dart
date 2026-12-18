import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app.dart';
import '../../core/persian.dart';
import '../../core/theme.dart';
import '../../data/plate_models.dart';
import '../widgets/common.dart';
import '../widgets/plate_visual.dart';

class PlateDetailScreen extends StatefulWidget {
  const PlateDetailScreen({super.key, required this.plate, this.initialLetter});

  final PlateCode plate;
  final String? initialLetter;

  @override
  State<PlateDetailScreen> createState() => _PlateDetailScreenState();
}

class _PlateDetailScreenState extends State<PlateDetailScreen> {
  late String _letter = widget.initialLetter ?? widget.plate.cities.keys.first;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    final plate = widget.plate;
    final repo = AppScope.of(context).repo;
    final city = plate.cities[_letter]!;
    final siblings = [
      for (final p in repo.provinceOf(plate).codes)
        if (p.code != plate.code) p,
    ];

    return Scaffold(
      body: SafeArea(
        child: Centered(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
            children: [
              Row(
                children: [
                  RoundButton(
                    icon: Icons.arrow_forward_rounded,
                    tooltip: 'بازگشت',
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                  const Spacer(),
                  RoundButton(
                    icon: Icons.copy_rounded,
                    tooltip: 'کپی',
                    onTap: () {
                      Clipboard.setData(
                        ClipboardData(
                          text:
                              '${toFa(plate.code)} $_letter — $city، ${plate.province}',
                        ),
                      );
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(const SnackBar(content: Text('کپی شد')));
                    },
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'کد ${toFa(plate.code)}',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: t.accent,
                ),
              ),
              Text(
                city,
                style: TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.w800,
                  height: 1.25,
                  color: t.ink,
                ),
              ),
              Text(
                'استان ${plate.province}',
                style: TextStyle(fontSize: 18, color: t.muted),
              ),
              if (plate.note != null) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: t.accentSoft,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: t.accent,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          plate.note!,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.7,
                            color: t.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 26),
              PlateVisual(code: plate.code, letter: _letter),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'نمونه پلاک',
                  style: TextStyle(fontSize: 12, color: t.muted),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'حرف‌های کد ${toFa(plate.code)}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: t.muted,
                ),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 3.2,
                children: [
                  for (final e in plate.cities.entries)
                    _LetterTile(
                      letter: e.key,
                      city: e.value,
                      selected: e.key == _letter,
                      onTap: () => setState(() => _letter = e.key),
                    ),
                ],
              ),
              if (siblings.isNotEmpty) ...[
                const SizedBox(height: 28),
                Text(
                  'کدهای دیگه‌ی ${plate.province}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: t.muted,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final p in siblings)
                      Pill(
                        label: '${toFa(p.code)} · ${p.primaryCity}',
                        onTap: () => Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (_) => PlateDetailScreen(plate: p),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LetterTile extends StatelessWidget {
  const _LetterTile({
    required this.letter,
    required this.city,
    required this.selected,
    required this.onTap,
  });

  final String letter;
  final String city;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    return Material(
      color: selected ? t.accent : t.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Text(
                letter,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: selected ? Colors.white : t.accent,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  city,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.3,
                    color: selected ? Colors.white : t.ink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
