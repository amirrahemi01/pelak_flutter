/// A group of plate letters that map to the same city under one code.
class CityGroup {
  const CityGroup(this.city, this.letters);

  final String city;
  final List<String> letters;
}

/// One two-digit plate code, its province and its letter-to-city mapping.
class PlateCode {
  PlateCode({
    required this.code,
    required this.province,
    required this.cities,
    this.note,
  }) : groups = _group(cities);

  final String code;
  final String province;

  /// Optional remark, e.g. that a code is shared between provinces.
  final String? note;

  /// Plate letter -> city.
  final Map<String, String> cities;

  /// [cities] grouped by city, the most common city first.
  final List<CityGroup> groups;

  String get primaryCity => groups.first.city;

  factory PlateCode.fromJson(String code, Map<String, dynamic> json) {
    return PlateCode(
      code: code,
      province: json['province'] as String,
      cities: Map<String, String>.from(json['cities'] as Map),
      note: json['note'] as String?,
    );
  }

  static List<CityGroup> _group(Map<String, String> cities) {
    final byCity = <String, List<String>>{};
    for (final e in cities.entries) {
      byCity.putIfAbsent(e.value, () => []).add(e.key);
    }
    final groups = [for (final e in byCity.entries) CityGroup(e.key, e.value)];
    // Stable sort: ties keep the data file's order.
    final indexed = groups.asMap().entries.toList()
      ..sort((a, b) {
        final byLen = b.value.letters.length.compareTo(a.value.letters.length);
        return byLen != 0 ? byLen : a.key.compareTo(b.key);
      });
    return [for (final e in indexed) e.value];
  }
}

/// A province with all of its plate codes.
class Province {
  const Province(this.name, this.codes);

  final String name;
  final List<PlateCode> codes;
}
