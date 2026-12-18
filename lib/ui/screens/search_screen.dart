import 'package:flutter/material.dart';

import '../../app.dart';
import '../../core/persian.dart';
import '../../core/theme.dart';
import '../../search/plate_search.dart';
import '../widgets/common.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  SearchScope _scope = SearchScope.all;

  static const _scopes = {
    SearchScope.all: 'همه',
    SearchScope.code: 'کد',
    SearchScope.city: 'شهر',
    SearchScope.province: 'استان',
  };

  // Quick starts; only codes present in the data are shown.
  static const _quickCodes = ['11', '12', '13', '46', '63'];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final t = context.tones;
    final query = _controller.text;
    final hits = app.search.search(query, scope: _scope);
    final quick = [
      for (final c in _quickCodes)
        if (app.repo.byCode(c) != null) app.repo.byCode(c)!,
    ];

    return Centered(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        children: [
          const ScreenHeader(title: 'جستجو'),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(28),
            ),
            padding: const EdgeInsetsDirectional.only(start: 18, end: 6),
            child: Row(
              children: [
                Icon(Icons.search_rounded, color: t.muted),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onChanged: (_) => setState(() {}),
                    textInputAction: TextInputAction.search,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: t.ink,
                    ),
                    decoration: InputDecoration(
                      hintText: 'کد، شهر یا استان رو بنویس',
                      hintStyle: TextStyle(color: t.muted),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                  ),
                ),
                if (query.isNotEmpty)
                  IconButton(
                    tooltip: 'پاک کردن',
                    icon: Icon(Icons.close_rounded, color: t.muted),
                    onPressed: () => setState(_controller.clear),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final e in _scopes.entries) ...[
                  Pill(
                    label: e.value,
                    selected: _scope == e.key,
                    onTap: () => setState(() => _scope = e.key),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 22),
          if (query.trim().isEmpty) ...[
            Text(
              'شاید اینا رو بخوای',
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
                for (final p in quick)
                  Pill(
                    label: '${p.province} ${toFa(p.code)}',
                    onTap: () => setState(() {
                      _scope = SearchScope.all;
                      _controller.text = toFa(p.code);
                    }),
                  ),
              ],
            ),
          ] else if (hits.isEmpty)
            const _EmptyState()
          else ...[
            Text(
              '${toFa(hits.length)} تا نتیجه',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: t.muted,
              ),
            ),
            const SizedBox(height: 4),
            for (var i = 0; i < hits.length; i++) ...[
              if (i > 0) const Divider(),
              HitTile(hit: hits[i]),
            ],
          ],
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Column(
        children: [
          Icon(Icons.search_off_rounded, size: 44, color: t.muted),
          const SizedBox(height: 12),
          Text(
            'چیزی پیدا نکردم',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: t.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'املای شهر رو چک کن یا کد دو رقمی رو بنویس.',
            textAlign: TextAlign.center,
            style: TextStyle(color: t.muted),
          ),
        ],
      ),
    );
  }
}
