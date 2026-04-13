import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tegamoto/main.dart';

void main() {
  testWidgets('TegaMoto app launches', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: TegaMotoApp()),
    );

    // Verify splash screen shows
    expect(find.text('TegaMoto'), findsOneWidget);
  });
}
