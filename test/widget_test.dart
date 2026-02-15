import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_prod_starter/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: App(),
      ),
    );

    // Verify that our welcome message is present.
    expect(find.text('Welcome to Flutter Production Starter'), findsOneWidget);
  });
}
