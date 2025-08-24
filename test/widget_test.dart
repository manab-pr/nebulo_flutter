// This is a basic Flutter widget test for the Nebulo app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:nebulo/main.dart';

void main() {
  testWidgets('Nebulo app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: NebuloApp(),
      ),
    );

    // Wait for the initial frame to render
    await tester.pump();

    // Verify that the app starts with the splash screen or initial route
    // Since the app uses routing, we expect a MaterialApp to be present
    expect(find.byType(MaterialApp), findsOneWidget);
    
    // The app should have proper title
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.title, equals('Nebulo'));
  });

  testWidgets('App has proper theme configuration', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: NebuloApp(),
      ),
    );

    await tester.pump();

    // Verify that the app has proper theme configuration
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme, isNotNull);
    expect(materialApp.darkTheme, isNotNull);
    expect(materialApp.debugShowCheckedModeBanner, isFalse);
  });
}
