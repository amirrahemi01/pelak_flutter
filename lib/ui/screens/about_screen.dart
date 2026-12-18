import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app.dart';
import '../../core/persian.dart';
import '../../core/theme.dart';
import '../widgets/common.dart';
import '../widgets/theme_toggle.dart';

final _website = Uri.parse('https://amirrahemi.com');

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _openWebsite(BuildContext context) async {
    final ok = await launchUrl(_website, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('نشد وب‌سایت رو باز کنم')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tones;
    final repo = AppScope.of(context).repo;
    return Centered(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        children: [
          const ScreenHeader(title: 'درباره', trailing: ThemeToggle()),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      toFa(repo.plates.length),
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.w300,
                        height: 1,
                        color: t.accent,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        'کد پلاک تو ${toFa(repo.provinces.length)} استان',
                        style: TextStyle(fontSize: 15, color: t.muted),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'پلاک‌یاب، فهرست کدهای پلاک ایران. همه‌چیز روی گوشی خودته '
                  'و اصلاً به اینترنت نیاز نداره.',
                  style: TextStyle(fontSize: 14, height: 1.9, color: t.ink),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: t.ink,
            borderRadius: BorderRadius.circular(30),
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () => _openWebsite(context),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Made by Amir',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: t.bg,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'amirrahemi.com',
                              style: TextStyle(
                                fontSize: 14,
                                color: t.bg.withValues(alpha: 0.65),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.north_east_rounded, color: t.bg),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
