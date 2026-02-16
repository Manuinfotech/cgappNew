import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/main.dart';

void main() {
  testWidgets('App starts and shows Splash Screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: MyApp(),
      ),
    );

    // Verify that the splash screen text is displayed.
    expect(find.text('CollegePortal'), findsOneWidget);

    // Wait for splash screen timer (3 seconds) + animation
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // After splash, it should be on Onboarding screen.
    // Check for Onboarding text "Find Your Dream College"
    expect(find.text('Find Your Dream College'), findsOneWidget);
  });
}
