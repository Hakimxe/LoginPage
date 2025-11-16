import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_page/widgets/membership.dart';

void main() {
  group('Membership Widget Tests', () {
    testWidgets('Membership renders all three options', (WidgetTester tester) async {
      String selectedMembership = 'Classic';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Membership(
              selectedMembership: selectedMembership,
              onMembershipChanged: (membership) {
                selectedMembership = membership;
              },
            ),
          ),
        ),
      );

      expect(find.text('Membership'), findsOneWidget);
      expect(find.text('Classic'), findsOneWidget);
      expect(find.text('Silver'), findsOneWidget);
      expect(find.text('Gold'), findsOneWidget);
    });

    testWidgets('Membership highlights selected option - Classic', (WidgetTester tester) async {
      String selectedMembership = 'Classic';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Membership(
              selectedMembership: selectedMembership,
              onMembershipChanged: (membership) {
                selectedMembership = membership;
              },
            ),
          ),
        ),
      );

      final classicAvatar = tester.widget<CircleAvatar>(
        find.byType(CircleAvatar).first,
      );
      expect(classicAvatar.backgroundColor, Colors.blue);
    });

    testWidgets('Membership selection changes when tapped', (WidgetTester tester) async {
      String selectedMembership = 'Classic';

      await tester.pumpWidget(
        StatefulBuilder(
          builder: (context, setState) {
            return MaterialApp(
              home: Scaffold(
                body: Membership(
                  selectedMembership: selectedMembership,
                  onMembershipChanged: (membership) {
                    setState(() {
                      selectedMembership = membership;
                    });
                  },
                ),
              ),
            );
          },
        ),
      );

      // Tap on Silver option
      await tester.tap(find.byType(GestureDetector).at(1));
      await tester.pump();

      expect(selectedMembership, 'Silver');
    });

    testWidgets('Membership displays bold text for selected option', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Membership(
              selectedMembership: 'Gold',
              onMembershipChanged: (membership) {},
            ),
          ),
        ),
      );

      final goldText = tester.widget<Text>(
        find.text('Gold'),
      );
      expect(goldText.style?.fontWeight, FontWeight.bold);
    });

    testWidgets('Membership can switch between all options', (WidgetTester tester) async {
      String selectedMembership = 'Classic';

      await tester.pumpWidget(
        StatefulBuilder(
          builder: (context, setState) {
            return MaterialApp(
              home: Scaffold(
                body: Membership(
                  selectedMembership: selectedMembership,
                  onMembershipChanged: (membership) {
                    setState(() {
                      selectedMembership = membership;
                    });
                  },
                ),
              ),
            );
          },
        ),
      );

      expect(selectedMembership, 'Classic');

      // Tap on Silver
      await tester.tap(find.byType(GestureDetector).at(1));
      await tester.pump();
      expect(selectedMembership, 'Silver');

      // Tap on Gold
      await tester.tap(find.byType(GestureDetector).at(2));
      await tester.pump();
      expect(selectedMembership, 'Gold');

      // Tap back on Classic
      await tester.tap(find.byType(GestureDetector).at(0));
      await tester.pump();
      expect(selectedMembership, 'Classic');
    });
  });
}
