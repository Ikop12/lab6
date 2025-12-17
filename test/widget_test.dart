import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:spacex_launches/main.dart';

void main() {
  testWidgets('SpaceX app initializes without errors',
      (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const SpaceXApp());

   
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('App shows correct title', (WidgetTester tester) async {
    await tester.pumpWidget(const SpaceXApp());

    // Find the AppBar and check title
    final appBarFinder = find.byType(AppBar);
    expect(appBarFinder, findsOneWidget);

    // Get the AppBar widget and check its title
    final AppBar appBar = tester.widget(appBarFinder) as AppBar;
    expect((appBar.title as Text).data, 'SpaceX Launches');
  });
}
