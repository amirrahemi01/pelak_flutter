import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pelak/core/persian.dart';
import 'package:pelak/data/plate_repository.dart';
import 'package:pelak/search/plate_search.dart';

void main() {
  final repo = PlateRepository.fromJson(
    File('assets/data/plates.json').readAsStringSync(),
  );
  final search = PlateSearch(repo);

  group('normalize', () {
    test('digits and letter variants', () {
      expect(normalize('۴۶'), '46');
      expect(normalize('٤٦'), '46');
      expect(normalize('كرمان'), normalize('کرمان'));
      expect(normalize('نجف‌آباد'), normalize('نجف آباد'));
    });
  });

  group('data', () {
    test('codes are two digits and every plate has cities', () {
      for (final p in repo.plates) {
        expect(RegExp(r'^\d{2}$').hasMatch(p.code), isTrue, reason: p.code);
        expect(p.cities, isNotEmpty, reason: p.code);
      }
    });
  });

  group('province order', () {
    test('follows the Persian alphabet', () {
      final names = repo.provinces.map((p) => p.name).toList();
      expect(names.first, startsWith('آذربایجان'));
      expect(names.indexOf('گیلان'), greaterThan(names.indexOf('کرمان')));
      expect(names.indexOf('اصفهان'), lessThan(names.indexOf('بوشهر')));
      expect(names.indexOf('همدان'), lessThan(names.indexOf('یزد')));
    });
  });

  group('corrected data', () {
    test('64 is Yazd and 32 is flagged as shared', () {
      expect(repo.byCode('64')!.province, 'یزد');
      expect(repo.byCode('32')!.note, isNotNull);
    });
    test('Tehran city has its extra codes', () {
      expect(
        repo.provinces.firstWhere((p) => p.name == 'تهران').codes.length,
        8,
      );
    });
  });

  group('search', () {
    test('code 46 is Rasht, Gilan', () {
      final hits = search.search('۴۶');
      expect(hits.first.plate.code, '46');
      expect(hits.first.plate.province, 'گیلان');
      expect(hits.first.title, 'رشت');
    });

    test('code plus letter narrows to one city', () {
      final hit = search.search('56 ب').single;
      expect(hit.title, 'انزلی');
    });

    test('city search finds every code that includes it', () {
      final codes = search.search('کرج').map((h) => h.plate.code).toSet();
      expect(codes, containsAll(['21', '30', '38', '68']));
    });

    test('province search lists its codes', () {
      final codes = search
          .search('گیلان', scope: SearchScope.province)
          .map((h) => h.plate.code);
      expect(codes, containsAll(['46', '56', '76']));
    });

    test('empty and unknown queries', () {
      expect(search.search('  '), isEmpty);
      expect(search.search('zzz'), isEmpty);
    });
  });
}
