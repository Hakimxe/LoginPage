import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_page/widgets/gender.dart';

void main() {
  group('Gender Widget Tests', () {
    testWidgets('Gender renders with Male and Female options', (WidgetTester tester) async {
      String selectedGender = 'Male';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Gender(
              selectedGender: selectedGender,
              onGenderChanged: (gender) {
                selectedGender = gender;
              },
            ),
          ),
        ),
      );

      expect(find.text('Gender'), findsOneWidget);
      expect(find.text('Male'), findsOneWidget);
      expect(find.text('Female'), findsOneWidget);
    });

    testWidgets('Gender highlights selected option - Male', (WidgetTester tester) async {
      String selectedGender = 'Male';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Gender(
              selectedGender: selectedGender,
              onGenderChanged: (gender) {
                selectedGender = gender;
              },
            ),
          ),
        ),
      );

      final maleAvatar = tester.widget<CircleAvatar>(
        find.byType(CircleAvatar).first,
      );
      expect(maleAvatar.backgroundColor, Colors.blue);
    });

    testWidgets('Gender selection changes when tapped', (WidgetTester tester) async {
      String selectedGender = 'Male';

      await tester.pumpWidget(
        StatefulBuilder(
          builder: (context, setState) {
            return MaterialApp(
              home: Scaffold(
                body: Gender(
                  selectedGender: selectedGender,
                  onGenderChanged: (gender) {
                    setState(() {
                      selectedGender = gender;
                    });
                  },
                ),
              ),
            );
          },
        ),
      );

      // Tap on Female option
      await tester.tap(find.byType(GestureDetector).at(1));
      await tester.pump();

      expect(selectedGender, 'Female');
    });

    testWidgets('Gender displays bold text for selected option', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Gender(
              selectedGender: 'Female',
              onGenderChanged: (gender) {},
            ),
          ),
        ),
      );

      final femaleText = tester.widget<Text>(
        find.text('Female'),
      );
      expect(femaleText.style?.fontWeight, FontWeight.bold);
    });
  });
}
