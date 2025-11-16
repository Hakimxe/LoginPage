import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:login_page/screens/login_screen.dart';
import 'package:login_page/services/auth_service.dart';

void main() {
  late AuthService authService;

  setUp(() {
    authService = AuthService();
  });

  Widget createLoginScreen() {
    return ChangeNotifierProvider<AuthService>.value(
      value: authService,
      child: MaterialApp(
        home: LoginScreen(),
      ),
    );
  }

  group('LoginScreen Widget Tests', () {
    testWidgets('Should display login form elements', (WidgetTester tester) async {
      await tester.pumpWidget(createLoginScreen());

      expect(find.text('Login'), findsOneWidget);
      expect(find.text('Welcome Back!'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2)); // Email and password
      expect(find.text('Remember me'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
      expect(find.text("Don't have an account? "), findsOneWidget);
      expect(find.text('Register here'), findsOneWidget);
    });

    testWidgets('Should show validation errors for empty fields', (WidgetTester tester) async {
      await tester.pumpWidget(createLoginScreen());

      // Tap login button without entering data
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();

      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('Should show validation error for invalid email', (WidgetTester tester) async {
      await tester.pumpWidget(createLoginScreen());

      // Enter invalid email
      await tester.enterText(find.byType(TextFormField).first, 'invalid-email');
      await tester.enterText(find.byType(TextFormField).last, 'password');

      // Tap login button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();

      expect(find.text('Please enter a valid email address'), findsOneWidget);
    });

    testWidgets('Should toggle remember me checkbox', (WidgetTester tester) async {
      await tester.pumpWidget(createLoginScreen());

      final checkboxFinder = find.byType(Checkbox);
      
      // Initially unchecked
      Checkbox checkbox = tester.widget(checkboxFinder);
      expect(checkbox.value, false);

      // Tap checkbox
      await tester.tap(checkboxFinder);
      await tester.pumpAndSettle();

      // Should be checked
      checkbox = tester.widget(checkboxFinder);
      expect(checkbox.value, true);
    });

    testWidgets('Should show error message on failed login', (WidgetTester tester) async {
      await tester.pumpWidget(createLoginScreen());

      // Enter credentials for non-existent user
      await tester.enterText(find.byType(TextFormField).first, 'test@example.com');
      await tester.enterText(find.byType(TextFormField).last, 'Password123');

      // Tap login button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pumpAndSettle();

      // Wait for async operation
      await tester.pump(Duration(seconds: 2));

      expect(find.text('User not found. Please register first.'), findsOneWidget);
    });

    testWidgets('Should show loading indicator during login', (WidgetTester tester) async {
      await tester.pumpWidget(createLoginScreen());

      // Enter valid credentials
      await tester.enterText(find.byType(TextFormField).first, 'test@example.com');
      await tester.enterText(find.byType(TextFormField).last, 'Password123');

      // Tap login button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();

      // Should show loading indicator
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
