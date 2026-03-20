import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:badminton_app/team_building_tab.dart';

void main() {
  group('TeamBuildingTab Tests', () {
    testWidgets('Initial state should have 0 participants', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: TeamBuildingTab())));

      expect(find.text('전체 참석자 (0명)'), findsOneWidget);
      expect(find.byType(ListTile), findsNothing);
    });

    testWidgets('Adding a valid participant updates list and clears text field', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: TeamBuildingTab())));

      // Find the text field for participant name
      final nameField = find.byType(TextField).first;
      final addButton = find.widgetWithText(ElevatedButton, '추가');

      // Enter a valid name
      await tester.enterText(nameField, '홍길동');
      await tester.pump();

      // Tap the add button
      await tester.tap(addButton);
      await tester.pump(); // Trigger frame to show updated list

      // Verify the participant was added
      expect(find.text('전체 참석자 (1명)'), findsOneWidget);
      expect(find.text('홍길동'), findsOneWidget);
      expect(find.byType(ListTile), findsOneWidget);

      // Verify the text field was cleared
      final textFieldWidget = tester.widget<TextField>(nameField);
      expect(textFieldWidget.controller?.text, isEmpty);
    });

    testWidgets('Adding an empty or whitespace participant is ignored', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: TeamBuildingTab())));

      final nameField = find.byType(TextField).first;
      final addButton = find.widgetWithText(ElevatedButton, '추가');

      // Enter whitespace
      await tester.enterText(nameField, '   ');
      await tester.pump();

      // Tap the add button
      await tester.tap(addButton);
      await tester.pump();

      // Verify no participant was added
      expect(find.text('전체 참석자 (0명)'), findsOneWidget);
      expect(find.byType(ListTile), findsNothing);
    });

    testWidgets('Adding multiple participants', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: TeamBuildingTab())));

      final nameField = find.byType(TextField).first;
      final addButton = find.widgetWithText(ElevatedButton, '추가');

      // Add first participant
      await tester.enterText(nameField, 'Alice');
      await tester.tap(addButton);
      await tester.pump();

      // Add second participant
      await tester.enterText(nameField, 'Bob');
      await tester.tap(addButton);
      await tester.pump();

      // Verify both were added
      expect(find.text('전체 참석자 (2명)'), findsOneWidget);
      expect(find.text('Alice'), findsOneWidget);
      expect(find.text('Bob'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(2));
    });
  });
}
