import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_page/widgets/input_field.dart';

void main() {
  group('InputField Widget Tests', () {
    testWidgets('InputField renders with label and hint text', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: InputField(
              label: 'Name',
              content: 'Enter your name',
            ),
          ),
        ),
      );

      expect(find.text('Name'), findsOneWidget);
      expect(find.byType(TextFormField), findsOneWidget);
    });

    testWidgets('InputField accepts controller', (WidgetTester tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: InputField(
              label: 'Email',
              content: 'your@email.com',
              controller: controller,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextFormField), 'test@example.com');
      expect(controller.text, 'test@example.com');

      controller.dispose();
    });

    testWidgets('InputField shows validation error', (WidgetTester tester) async {
      final formKey = GlobalKey<FormState>();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Form(
              key: formKey,
              child: InputField(
                label: 'Email',
                content: 'your@email.com',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required';
                  }
                  return null;
                },
              ),
            ),
          ),
        ),
      );

      formKey.currentState!.validate();
      await tester.pump();

      expect(find.text('Email is required'), findsOneWidget);
    });

    testWidgets('InputField validation passes with valid input', (WidgetTester tester) async {
      final formKey = GlobalKey<FormState>();
      final controller = TextEditingController(text: 'test@example.com');

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Form(
              key: formKey,
              child: InputField(
                label: 'Email',
                content: 'your@email.com',
                controller: controller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required';
                  }
                  return null;
                },
              ),
            ),
          ),
        ),
      );

      final isValid = formKey.currentState!.validate();
      expect(isValid, true);

      controller.dispose();
    });
  });
}
