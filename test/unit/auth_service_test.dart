import 'package:flutter_test/flutter_test.dart';
import 'package:login_page/services/auth_service.dart';
import 'package:login_page/models/user_model.dart';

void main() {
  late AuthService authService;

  setUp(() {
    authService = AuthService();
  });

  group('AuthService Registration Tests', () {
    test('Should register new user successfully', () async {
      final result = await authService.register(
        name: 'John Doe',
        email: 'john@example.com',
        password: 'Password123',
        phone: '+1234567890',
      );

      expect(result, true);
      expect(authService.currentUser, isNotNull);
      expect(authService.currentUser!.name, 'John Doe');
      expect(authService.currentUser!.email, 'john@example.com');
      expect(authService.isAuthenticated, true);
      expect(authService.errorMessage, null);
    });

    test('Should not register user with existing email', () async {
      // Register first user
      await authService.register(
        name: 'John Doe',
        email: 'john@example.com',
        password: 'Password123',
      );

      // Try to register with same email
      final result = await authService.register(
        name: 'Jane Doe',
        email: 'john@example.com',
        password: 'Password456',
      );

      expect(result, false);
      expect(authService.errorMessage, 'User with this email already exists.');
    });

    test('Should register user with all optional fields', () async {
      final result = await authService.register(
        name: 'Jane Doe',
        email: 'jane@example.com',
        password: 'Password123',
        phone: '+9876543210',
        dateOfBirth: '15/05/1990',
        gender: 'Female',
        membership: 'Gold',
        customerId: '12345678',
      );

      expect(result, true);
      expect(authService.currentUser!.phone, '+9876543210');
      expect(authService.currentUser!.dateOfBirth, '15/05/1990');
      expect(authService.currentUser!.gender, 'Female');
      expect(authService.currentUser!.membership, 'Gold');
      expect(authService.currentUser!.customerId, '12345678');
    });
  });

  group('AuthService Login Tests', () {
    setUp(() async {
      // Register a user for login tests
      await authService.register(
        name: 'Test User',
        email: 'test@example.com',
        password: 'Password123',
      );
      authService.logout(); // Logout after registration
    });

    test('Should login with correct credentials', () async {
      final result = await authService.login('test@example.com', 'Password123');

      expect(result, true);
      expect(authService.currentUser, isNotNull);
      expect(authService.currentUser!.email, 'test@example.com');
      expect(authService.isAuthenticated, true);
      expect(authService.errorMessage, null);
    });

    test('Should not login with incorrect password', () async {
      final result = await authService.login('test@example.com', 'WrongPassword');

      expect(result, false);
      expect(authService.currentUser, null);
      expect(authService.isAuthenticated, false);
      expect(authService.errorMessage, 'Incorrect password. Please try again.');
    });

    test('Should not login with non-existent email', () async {
      final result = await authService.login('nonexistent@example.com', 'Password123');

      expect(result, false);
      expect(authService.currentUser, null);
      expect(authService.isAuthenticated, false);
      expect(authService.errorMessage, 'User not found. Please register first.');
    });
  });

  group('AuthService Logout Tests', () {
    test('Should logout user successfully', () async {
      // Register and login
      await authService.register(
        name: 'Test User',
        email: 'test@example.com',
        password: 'Password123',
      );

      expect(authService.isAuthenticated, true);

      // Logout
      authService.logout();

      expect(authService.currentUser, null);
      expect(authService.isAuthenticated, false);
      expect(authService.errorMessage, null);
    });
  });

  group('AuthService Update Profile Tests', () {
    test('Should update user profile successfully', () async {
      // Register user
      await authService.register(
        name: 'Test User',
        email: 'test@example.com',
        password: 'Password123',
      );

      final updatedUser = authService.currentUser!.copyWith(
        name: 'Updated Name',
        phone: '+1111111111',
      );

      final result = await authService.updateProfile(updatedUser);

      expect(result, true);
      expect(authService.currentUser!.name, 'Updated Name');
      expect(authService.currentUser!.phone, '+1111111111');
    });

    test('Should not update profile when not logged in', () async {
      final user = User(
        id: '123',
        name: 'Test',
        email: 'test@example.com',
      );

      final result = await authService.updateProfile(user);

      expect(result, false);
      expect(authService.errorMessage, 'No user logged in');
    });
  });

  group('AuthService Helper Methods Tests', () {
    test('Should check if email exists', () async {
      await authService.register(
        name: 'Test User',
        email: 'test@example.com',
        password: 'Password123',
      );

      expect(authService.emailExists('test@example.com'), true);
      expect(authService.emailExists('nonexistent@example.com'), false);
    });

    test('Should clear error message', () async {
      await authService.login('nonexistent@example.com', 'password');
      
      expect(authService.errorMessage, isNotNull);
      
      authService.clearError();
      
      expect(authService.errorMessage, null);
    });
  });

  group('AuthService Loading State Tests', () {
    test('Should set loading state during registration', () async {
      final future = authService.register(
        name: 'Test User',
        email: 'test@example.com',
        password: 'Password123',
      );

      // Check loading state is true during operation
      expect(authService.isLoading, true);

      await future;

      // Check loading state is false after operation
      expect(authService.isLoading, false);
    });

    test('Should set loading state during login', () async {
      await authService.register(
        name: 'Test User',
        email: 'test@example.com',
        password: 'Password123',
      );
      authService.logout();

      final future = authService.login('test@example.com', 'Password123');

      expect(authService.isLoading, true);

      await future;

      expect(authService.isLoading, false);
    });
  });
}
