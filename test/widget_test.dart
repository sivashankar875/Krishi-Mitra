// Basic smoke test for BhoomiQ.
//
// This default test file is created automatically by Flutter and often
// goes stale once you build out your real screens (it usually still
// references the starter counter-app code). This version just checks
// that the app boots and shows the login screen without crashing.

import 'package:flutter_test/flutter_test.dart';

import 'package:bhoomiq/main.dart';

void main() {
  testWidgets('App loads and shows login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const BhoomiQApp());

    // Confirm the brand name renders on the login screen.
    expect(find.text('BhoomiQ'), findsOneWidget);

    // Confirm the phone field placeholder is present.
    expect(find.text('Send OTP'), findsOneWidget);
  });
}