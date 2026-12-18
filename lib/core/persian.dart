const _faDigits = '۰۱۲۳۴۵۶۷۸۹';
const _arDigits = '٠١٢٣٤٥٦٧٨٩';

/// Converts Latin digits in [input] to Persian digits.
String toFa(Object input) {
  final buffer = StringBuffer();
  for (final unit in input.toString().runes) {
    final ch = String.fromCharCode(unit);
    final i = '0123456789'.indexOf(ch);
    buffer.write(i >= 0 ? _faDigits[i] : ch);
  }
  return buffer.toString();
}

/// Normalizes text for matching: Latin/Persian/Arabic digits become Latin,
/// Arabic letter variants become Persian, and ZWNJ, spaces and diacritics
/// are dropped.
String normalize(String input) {
  final buffer = StringBuffer();
  for (final unit in input.runes) {
    final ch = String.fromCharCode(unit);
    final fa = _faDigits.indexOf(ch);
    final ar = _arDigits.indexOf(ch);
    if (fa >= 0) {
      buffer.write(fa);
    } else if (ar >= 0) {
      buffer.write(ar);
    } else if (ch == 'ي' || ch == 'ى') {
      buffer.write('ی');
    } else if (ch == 'ك') {
      buffer.write('ک');
    } else if (ch == 'ۀ' || ch == 'ة') {
      buffer.write('ه');
    } else if (ch == 'أ' || ch == 'إ') {
      buffer.write('ا');
    } else if (ch == '‌' ||
        ch == '‍' ||
        ch == ' ' ||
        ch == 'ـ' ||
        (unit >= 0x064B && unit <= 0x065F)) {
      continue;
    } else {
      buffer.write(ch.toLowerCase());
    }
  }
  return buffer.toString();
}

const _alphabet = 'آاأإءبپتثجچحخدذرزژسشصضطظعغفقکگلمنوهی';

/// Compares [a] and [b] in Persian alphabetical order (ZWNJ and spaces
/// first, digits before letters).
int persianCompare(String a, String b) {
  int rank(String ch) {
    final fixed = normalize(ch).isEmpty ? ' ' : normalize(ch);
    final i = _alphabet.indexOf(fixed);
    if (fixed == ' ') return -1;
    return i >= 0 ? 100 + i : fixed.codeUnitAt(0);
  }

  final x = a.replaceAll('\u200c', ' ');
  final y = b.replaceAll('\u200c', ' ');
  final n = x.length < y.length ? x.length : y.length;
  for (var i = 0; i < n; i++) {
    final c = rank(x[i]).compareTo(rank(y[i]));
    if (c != 0) return c;
  }
  return x.length.compareTo(y.length);
}
