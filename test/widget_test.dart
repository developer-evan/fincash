import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fincash/app.dart';

void main() {
  testWidgets('FinCash app launches splash screen', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: FinCashApp(),
      ),
    );

    expect(find.text('FinCash'), findsOneWidget);
    expect(find.text('Your money, simplified'), findsOneWidget);

    // Advance past splash navigation delay to avoid pending timers.
    await tester.pump(const Duration(milliseconds: 1800));
  });
}
