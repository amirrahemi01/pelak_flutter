import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pelak/ui/widgets/plate_visual.dart';

void main() {
  testWidgets('plate reads 12 ب 345 left to right', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('fa'),
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: Center(
              child: SizedBox(width: 350, child: PlateVisual(code: '46')),
            ),
          ),
        ),
      ),
    );
    // The test font is wider than Vazirmatn; only positions matter here.
    tester.takeException();
    final a = tester.getCenter(find.text('۱۲')).dx;
    final b = tester.getCenter(find.text('ب')).dx;
    final c = tester.getCenter(find.text('۳۴۵')).dx;
    expect(a < b && b < c, isTrue, reason: '$a $b $c');
  });
}
