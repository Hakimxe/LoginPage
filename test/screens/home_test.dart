import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_page/screens/home.dart';
import 'package:login_page/widgets/input_field.dart';
import 'package:login_page/widgets/gender.dart';
import 'package:login_page/widgets/membership.dart';

void main() {
  group('Home Screen Integration Tests', () {
    testWidgets('Home screen renders all components', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Check if all input fields are present
      expect(find.text('Name'), findsOneWidget);
      expect(find.text('Date of birth'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Mobile'), findsOneWidget);
      expect(find.text('Customer ID'), findsOneWidget);

      // Check if Gender widget is present
      expect(find.byType(Gender), findsOneWidget);

      // Check if Membership widget is present
      expect(find.byType(Membership), findsOneWidget);

      // Check if buttons are present
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
    });

    testWidgets('Form validation shows errors for empty fields', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Tap Save button without filling form
      await tester.tap(find.text('Save'));
      await tester.pump();

      // Check for validation error messages
      expect(find.text('Name is required'), findsOneWidget);
      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Mobile is required'), findsOneWidget);
    });

    testWidgets('Form validation fails for invalid email', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Find email field and enter invalid email
      final emailField = find.byType(TextFormField).at(3);
      await tester.enterText(emailField, 'invalidemail');

      // Tap Save button
      await tester.tap(find.text('Save'));
      await tester.pump();

      expect(find.text('Enter a valid email'), findsOneWidget);
    });

    testWidgets('Form validation fails for invalid mobile', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Find mobile field and enter invalid mobile
      final mobileField = find.byType(TextFormField).at(4);
      await tester.enterText(mobileField, '123');

      // Tap Save button
      await tester.tap(find.text('Save'));
      await tester.pump();

      expect(find.text('Enter a valid mobile number'), findsOneWidget);
    });

    testWidgets('Form submits successfully with valid data', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Fill all required fields
      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '01/01/1990');
      await tester.enterText(find.byType(TextFormField).at(2), 'john@example.com');
      await tester.enterText(find.byType(TextFormField).at(3), 'john@example.com');
      await tester.enterText(find.byType(TextFormField).at(4), '+1234567890');
      await tester.enterText(find.byType(TextFormField).at(5), '12345');

      // Tap Save button
      await tester.tap(find.text('Save'));
      await tester.pump();

      // Check for success message
      expect(find.text('Form saved successfully!'), findsOneWidget);
    });

    testWidgets('Cancel button clears form', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Fill some fields
      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(3), 'john@example.com');

      // Tap Cancel button
      await tester.tap(find.text('Cancel'));
      await tester.pump();

      // Verify fields are cleared
      final nameField = tester.widget<TextFormField>(find.byType(TextFormField).at(0));
      final emailField = tester.widget<TextFormField>(find.byType(TextFormField).at(3));

      expect(nameField.controller?.text, '');
      expect(emailField.controller?.text, '');
    });

    testWidgets('Gender selection works correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Find and tap Female gender option
      final femaleGesture = find.byType(GestureDetector).at(1);
      await tester.tap(femaleGesture);
      await tester.pump();

      // Verify the selection changed
      final genderWidget = tester.widget<Gender>(find.byType(Gender));
      expect(genderWidget.selectedGender, 'Female');
    });

    testWidgets('Membership selection works correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Find and tap Gold membership option (3rd gesture detector after gender ones)
      final goldGesture = find.byType(GestureDetector).at(4);
      await tester.tap(goldGesture);
      await tester.pump();

      // Verify the selection changed
      final membershipWidget = tester.widget<Membership>(find.byType(Membership));
      expect(membershipWidget.selectedMembership, 'Gold');
    });

    testWidgets('Email validation accepts valid email formats', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Fill valid data
      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '01/01/1990');
      await tester.enterText(find.byType(TextFormField).at(2), 'john@example.com');
      await tester.enterText(find.byType(TextFormField).at(3), 'test.user@example.co.uk');
      await tester.enterText(find.byType(TextFormField).at(4), '+1234567890');
      await tester.enterText(find.byType(TextFormField).at(5), '12345');

      // Tap Save button
      await tester.tap(find.text('Save'));
      await tester.pump();

      // Should not show email validation error
      expect(find.text('Enter a valid email'), findsNothing);
    });

    testWidgets('Mobile validation accepts various formats', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Home(),
        ),
      );

      // Fill valid data with different mobile format
      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '01/01/1990');
      await tester.enterText(find.byType(TextFormField).at(2), 'john@example.com');
      await tester.enterText(find.byType(TextFormField).at(3), 'john@example.com');
      await tester.enterText(find.byType(TextFormField).at(4), '123-456-7890');
      await tester.enterText(find.byType(TextFormField).at(5), '12345');

      // Tap Save button
      await tester.tap(find.text('Save'));
      await tester.pump();

      // Should not show mobile validation error
      expect(find.text('Enter a valid mobile number'), findsNothing);
    });
  });
}
