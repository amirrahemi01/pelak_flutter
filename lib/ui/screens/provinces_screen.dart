import 'package:flutter/material.dart';

import '../../app.dart';
import '../../core/persian.dart';
import '../../core/theme.dart';
import '../../data/plate_models.dart';
import '../../search/plate_search.dart';
import '../widgets/common.dart';

class ProvincesScreen extends StatefulWidget {
  const ProvincesScreen({super.key});

  @override
  State<ProvincesScreen> createState() => _ProvincesScreenState();
}

class _ProvincesScreenState extends State<ProvincesScreen> {
  String _filter = '';

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    final provinces = AppScope.of(context).repo.provinces;
    final q = normalize(_filter);
    final shown = [
      for (final p in provinces)
        if (q.isEmpty || normalize(p.name).contains(q)) p,
    ];
    final wide = MediaQuery.sizeOf(context).width >= 560;

    return Centered(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        children: [
          const ScreenHeader(title: 'استان‌ها'),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(28),
            ),
            padding: const EdgeInsetsDirectional.only(start: 18, end: 18),
            child: Row(
              children: [
                Icon(Icons.search_rounded, color: t.muted),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => _filter = v),
                    style: TextStyle(fontSize: 16, color: t.ink),
                    decoration: InputDecoration(
                      hintText: 'اسم استان رو بنویس',
                      hintStyle: TextStyle(color: t.muted),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: shown.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: wide ? 3 : 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              mainAxisExtent: 128,
            ),
            itemBuilder: (_, i) => _ProvinceTile(province: shown[i]),
          ),
        ],
      ),
    );
  }
}

class _ProvinceTile extends StatelessWidget {
  const _ProvinceTile({required this.province});

  final Province province;

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    final codes = province.codes.map((c) => toFa(c.code)).take(4).join(' · ');
    final more = province.codes.length > 4 ? ' …' : '';
    return Material(
      color: t.surface,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ProvinceScreen(province: province),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                toFa(province.codes.length),
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w300,
                  height: 1.1,
                  color: t.accent,
                ),
              ),
              const Spacer(),
              Text(
                province.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: t.ink,
                ),
              ),
              Text(
                '$codes$more',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: t.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// All plate codes of one province.
class ProvinceScreen extends StatelessWidget {
  const ProvinceScreen({super.key, required this.province});

  final Province province;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Centered(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
            children: [
              Row(
                children: [
                  RoundButton(
                    icon: Icons.arrow_forward_rounded,
                    tooltip: 'بازگشت',
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                province.name,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: context.tones.ink,
                ),
              ),
              Text(
                '${toFa(province.codes.length)} کد پلاک',
                style: TextStyle(color: context.tones.muted),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < province.codes.length; i++) ...[
                if (i > 0) const Divider(),
                HitTile(hit: SearchHit(province.codes[i])),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
