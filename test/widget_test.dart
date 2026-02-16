import 'package:cgapp_new/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App starts with Splash Screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that Splash Screen is displayed.
    expect(find.text('College Portal'), findsOneWidget);
    expect(find.byIcon(Icons.school), findsOneWidget);
  });

  testWidgets('Splash navigates to Onboarding', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Wait for timer
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Verify Onboarding Screen
    expect(find.text('Find Your Perfect College'), findsOneWidget);
  });
}
