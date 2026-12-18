import 'package:flutter/material.dart';

import '../../core/persian.dart';
import '../../core/theme.dart';

class _Flag extends StatelessWidget {
  const _Flag({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final h = width * 0.66;
    return ClipRRect(
      borderRadius: BorderRadius.circular(1.5),
      child: SizedBox(
        width: width,
        height: h,
        child: Column(
          children: [
            Expanded(
              child: ColoredBox(
                color: PlateColors.flagGreen,
                child: SizedBox(width: width),
              ),
            ),
            Expanded(
              child: ColoredBox(
                color: Colors.white,
                child: SizedBox(width: width),
              ),
            ),
            Expanded(
              child: ColoredBox(
                color: PlateColors.flagRed,
                child: SizedBox(width: width),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Strip extends StatelessWidget {
  const _Strip({required this.width, required this.fontSize});

  final double width;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      color: PlateColors.strip,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _Flag(width: width * 0.5),
          SizedBox(height: fontSize * 0.5),
          Text(
            'IRAN',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize,
              height: 1.1,
              fontWeight: FontWeight.w700,
              fontFamily: 'Vazirmatn',
            ),
          ),
        ],
      ),
    );
  }
}

/// Full-size illustration of an Iranian plate with the province [code]
/// highlighted. The digits and [letter] are a generic sample; with
/// [asInput] they are faded so the code box reads as the active field.
class PlateVisual extends StatelessWidget {
  const PlateVisual({
    super.key,
    required this.code,
    this.letter = 'ب',
    this.asInput = false,
  });

  final String code;
  final String letter;
  final bool asInput;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: AspectRatio(
        aspectRatio: 4.2,
        child: Container(
          decoration: BoxDecoration(
            color: PlateColors.body,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: PlateColors.ink, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.10),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: LayoutBuilder(
              builder: (context, c) {
                final h = c.maxHeight;
                final big = TextStyle(
                  fontFamily: 'Vazirmatn',
                  fontSize: h * 0.52,
                  fontWeight: FontWeight.w700,
                  color: PlateColors.ink,
                  height: 1.1,
                );
                TextStyle faded(TextStyle s) => asInput
                    ? s.copyWith(color: PlateColors.ink.withValues(alpha: 0.18))
                    : s;
                return Row(
                  children: [
                    _Strip(width: h * 0.62, fontSize: h * 0.14),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(toFa('12'), style: faded(big)),
                          Text(letter, style: letter == '–' ? faded(big) : big),
                          Text(toFa('345'), style: faded(big)),
                        ],
                      ),
                    ),
                    Container(
                      width: h * 1.25,
                      decoration: BoxDecoration(
                        color: plateBlue.withValues(
                          alpha: asInput ? 0.16 : 0.1,
                        ),
                        border: const Border(
                          left: BorderSide(color: PlateColors.ink, width: 2),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'ایران',
                            style: TextStyle(
                              fontFamily: 'Vazirmatn',
                              fontSize: h * 0.17,
                              fontWeight: FontWeight.w500,
                              color: PlateColors.ink,
                              height: 1.1,
                            ),
                          ),
                          Text(
                            toFa(code.padRight(2, '–')),
                            style: big.copyWith(
                              color: plateBlue,
                              fontSize: h * 0.56,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
