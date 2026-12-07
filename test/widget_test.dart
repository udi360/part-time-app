import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:part_time_app/app.dart';
import 'package:part_time_app/core/formatters.dart';

void main() {
  testWidgets('Role screen opens the manager and worker homes', (tester) async {
    await tester.pumpWidget(const PartTimeApp(firebaseReady: false));

    expect(find.textContaining('Firebase not connected'), findsOneWidget);

    await tester.tap(find.byKey(const Key('role-manager')));
    await tester.pumpAndSettle();
    expect(find.text('Drink sampling promoters'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('role-worker')));
    await tester.pumpAndSettle();
    expect(find.text('Leaflet distribution'), findsOneWidget);
    expect(find.text('Bid'), findsWidgets);
  });

  test('Rupee formatting adds commas', () {
    expect(formatLkr(500), 'Rs 500');
    expect(formatLkr(24000), 'Rs 24,000');
    expect(formatLkr(1250000), 'Rs 1,250,000');
  });
}
