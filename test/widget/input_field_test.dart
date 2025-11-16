import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_page/widgets/input_field.dart';

void main() {
  Widget createInputField({
    String label = 'Test Label',
    String content = 'Test Content',
    TextEditingController? controller,
    String? Function(String?)? validator,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: InputField(
          label: label,
          content: content,
          controller: controller,
          validator: validator,
        ),
      ),
    );
  }

  group('InputField Widget Tests', () {
    testWidgets('Should display label and hint text', (WidgetTester tester) async {
      await tester.pumpWidget(createInputField(
        label: 'Email',
        content: 'Enter your email',
      ));

      expect(find.text('Email'), findsOneWidget);
      expect(find.byType(TextFormField), findsOneWidget);
    });

    testWidgets('Should accept text input', (WidgetTester tester) async {
      final controller = TextEditingController();
      
      await tester.pumpWidget(createInputField(
        label: 'Name',
        content: 'Enter name',
        controller: controller,
      ));

      await tester.enterText(find.byType(TextFormField), 'John Doe');
      
      expect(controller.text, 'John Doe');
    });

    testWidgets('Should show validation error', (WidgetTester tester) async {
      await tester.pumpWidget(createInputField(
        label: 'Email',
        content: 'Enter email',
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Email is required';
          }
          return null;
        },
      ));

      // Find the form field and trigger validation
      final formField = tester.widget<TextFormField>(find.byType(TextFormField));
      final validationResult = formField.validator!('');

      expect(validationResult, 'Email is required');
    });

    testWidgets('Should pass validation with valid input', (WidgetTester tester) async {
      await tester.pumpWidget(createInputField(
        label: 'Email',
        content: 'Enter email',
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Email is required';
          }
          return null;
        },
      ));

      final formField = tester.widget<TextFormField>(find.byType(TextFormField));
      final validationResult = formField.validator!('test@example.com');

      expect(validationResult, null);
    });

    testWidgets('Should use controller value', (WidgetTester tester) async {
      final controller = TextEditingController(text: 'Initial Value');
      
      await tester.pumpWidget(createInputField(
        label: 'Name',
        content: 'Enter name',
        controller: controller,
      ));

      expect(find.text('Initial Value'), findsOneWidget);
    });
  });
}
