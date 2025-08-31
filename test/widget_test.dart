// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:week_4/main.dart';
import 'package:week_4/screens/posts_screen.dart';
import 'package:week_4/screens/users_screen.dart';

void main() {
  testWidgets('App loads and displays home screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the home screen is displayed.
    expect(find.text('API Integration Demo'), findsNWidgets(2)); // Title appears twice
    expect(find.text('View Posts'), findsOneWidget);
    expect(find.text('View Users'), findsOneWidget);
  });

  testWidgets('Posts screen loads with loading indicator', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(
      home: PostsScreen(),
    ));

    // Verify that the loading indicator is displayed initially.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Users screen loads with loading indicator', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(
      home: UsersScreen(),
    ));

    // Verify that the loading indicator is displayed initially.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
