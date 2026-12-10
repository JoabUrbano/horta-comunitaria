import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/main.dart';
import 'package:horta_app/features/auth/screens/login_screen.dart';

void main() {
  testWidgets('App routing smoke test - Login Screen is displayed', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: HortaApp()));

    // Wait for the route to settle
    await tester.pumpAndSettle();

    // Verify that the LoginScreen is rendered.
    expect(find.byType(LoginScreen), findsOneWidget);

    // Check for essential login elements
    expect(find.text('Horta Comunitária'), findsOneWidget);
    expect(find.text('Entrar'), findsWidgets);
  });
}
