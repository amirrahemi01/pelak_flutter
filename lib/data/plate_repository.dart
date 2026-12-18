import 'dart:convert';

import 'package:flutter/services.dart';

import '../core/persian.dart';
import 'plate_models.dart';

/// Loads and indexes the bundled plate data (`assets/data/plates.json`).
class PlateRepository {
  PlateRepository(this.plates) : provinces = _groupByProvince(plates);

  static const assetPath = 'assets/data/plates.json';

  /// All plate codes, sorted by code.
  final List<PlateCode> plates;

  /// All provinces, in Persian alphabetical order.
  final List<Province> provinces;

  static Future<PlateRepository> load([AssetBundle? bundle]) async {
    final raw = await (bundle ?? rootBundle).loadString(assetPath);
    return PlateRepository.fromJson(raw);
  }

  factory PlateRepository.fromJson(String raw) {
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final plates = [
      for (final e in map.entries)
        PlateCode.fromJson(e.key, e.value as Map<String, dynamic>),
    ]..sort((a, b) => int.parse(a.code).compareTo(int.parse(b.code)));
    return PlateRepository(plates);
  }

  PlateCode? byCode(String code) {
    for (final p in plates) {
      if (p.code == code) return p;
    }
    return null;
  }

  Province provinceOf(PlateCode plate) =>
      provinces.firstWhere((p) => p.name == plate.province);

  static List<Province> _groupByProvince(List<PlateCode> plates) {
    final byName = <String, List<PlateCode>>{};
    for (final p in plates) {
      byName.putIfAbsent(p.province, () => []).add(p);
    }
    return [for (final e in byName.entries) Province(e.key, e.value)]
      ..sort((a, b) => persianCompare(a.name, b.name));
  }
}
