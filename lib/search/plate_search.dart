import '../core/persian.dart';
import '../data/plate_models.dart';
import '../data/plate_repository.dart';

enum SearchScope { all, code, city, province }

/// One search result: a plate code, and the city/letters that matched.
class SearchHit {
  const SearchHit(this.plate, {this.city, this.letters = const []});

  final PlateCode plate;

  /// The matched city, or null when the whole code matched.
  final String? city;
  final List<String> letters;

  String get title => city ?? plate.primaryCity;
}

class PlateSearch {
  PlateSearch(this.repo);

  final PlateRepository repo;

  List<SearchHit> search(String query, {SearchScope scope = SearchScope.all}) {
    final q = normalize(query);
    if (q.isEmpty) return const [];

    final scored = <(int, SearchHit)>[];
    final digits = RegExp(r'^\d+').stringMatch(q) ?? '';
    final rest = q.substring(digits.length);

    final byCode = scope == SearchScope.all || scope == SearchScope.code;
    final byCity = scope == SearchScope.all || scope == SearchScope.city;
    final byProvince =
        scope == SearchScope.all || scope == SearchScope.province;

    for (final plate in repo.plates) {
      if (byCode && digits.isNotEmpty) {
        if (plate.code == digits) {
          // "46 ب" narrows to a single letter.
          final letter = rest.isEmpty
              ? null
              : plate.cities.keys
                    .where((l) => normalize(l) == rest)
                    .firstOrNull;
          if (rest.isEmpty || letter != null) {
            scored.add((
              0,
              letter == null
                  ? SearchHit(plate)
                  : SearchHit(
                      plate,
                      city: plate.cities[letter],
                      letters: [letter],
                    ),
            ));
            continue;
          }
        } else if (rest.isEmpty && plate.code.startsWith(digits)) {
          scored.add((1, SearchHit(plate)));
          continue;
        }
      }
      if (digits.isNotEmpty) continue;

      if (byCity) {
        var matched = false;
        for (final g in plate.groups) {
          final c = normalize(g.city);
          if (c.contains(q)) {
            matched = true;
            scored.add((
              c == q ? 2 : (c.startsWith(q) ? 3 : 4),
              SearchHit(plate, city: g.city, letters: g.letters),
            ));
          }
        }
        if (matched) continue;
      }
      if (byProvince && normalize(plate.province).contains(q)) {
        scored.add((5, SearchHit(plate)));
      }
    }

    // Stable: equal scores keep plate-code order.
    final indexed = scored.asMap().entries.toList()
      ..sort((a, b) {
        final byScore = a.value.$1.compareTo(b.value.$1);
        return byScore != 0 ? byScore : a.key.compareTo(b.key);
      });
    return [for (final e in indexed) e.value.$2];
  }
}
