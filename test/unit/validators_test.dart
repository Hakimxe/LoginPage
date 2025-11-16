import 'package:flutter_test/flutter_test.dart';
import 'package:login_page/utils/validators.dart';

void main() {
  group('Email Validation Tests', () {
    test('Valid email should return null', () {
      expect(Validators.validateEmail('test@example.com'), null);
      expect(Validators.validateEmail('user.name@domain.co.uk'), null);
      expect(Validators.validateEmail('user+tag@example.com'), null);
    });

    test('Empty email should return error', () {
      expect(Validators.validateEmail(''), 'Email is required');
      expect(Validators.validateEmail(null), 'Email is required');
    });

    test('Invalid email format should return error', () {
      expect(Validators.validateEmail('invalid'), 'Please enter a valid email address');
      expect(Validators.validateEmail('invalid@'), 'Please enter a valid email address');
      expect(Validators.validateEmail('@example.com'), 'Please enter a valid email address');
      expect(Validators.validateEmail('invalid@.com'), 'Please enter a valid email address');
    });
  });

  group('Password Validation Tests', () {
    test('Valid password should return null', () {
      expect(Validators.validatePassword('Password123'), null);
      expect(Validators.validatePassword('MyP@ssw0rd'), null);
    });

    test('Empty password should return error', () {
      expect(Validators.validatePassword(''), 'Password is required');
      expect(Validators.validatePassword(null), 'Password is required');
    });

    test('Short password should return error', () {
      expect(Validators.validatePassword('Pass1'), 'Password must be at least 8 characters long');
    });

    test('Password without uppercase should return error', () {
      expect(Validators.validatePassword('password123'), 'Password must contain at least one uppercase letter');
    });

    test('Password without lowercase should return error', () {
      expect(Validators.validatePassword('PASSWORD123'), 'Password must contain at least one lowercase letter');
    });

    test('Password without number should return error', () {
      expect(Validators.validatePassword('Password'), 'Password must contain at least one number');
    });
  });

  group('Name Validation Tests', () {
    test('Valid name should return null', () {
      expect(Validators.validateName('John Doe'), null);
      expect(Validators.validateName('Mary'), null);
      expect(Validators.validateName('Jean Pierre'), null);
    });

    test('Empty name should return error', () {
      expect(Validators.validateName(''), 'Name is required');
      expect(Validators.validateName(null), 'Name is required');
    });

    test('Short name should return error', () {
      expect(Validators.validateName('A'), 'Name must be at least 2 characters long');
    });

    test('Name with numbers should return error', () {
      expect(Validators.validateName('John123'), 'Name can only contain letters and spaces');
    });

    test('Name with special characters should return error', () {
      expect(Validators.validateName('John@Doe'), 'Name can only contain letters and spaces');
    });
  });

  group('Phone Validation Tests', () {
    test('Valid phone should return null', () {
      expect(Validators.validatePhone('+22994684468'), null);
      expect(Validators.validatePhone('1234567890'), null);
      expect(Validators.validatePhone('+123456789012345'), null);
    });

    test('Empty phone should return error', () {
      expect(Validators.validatePhone(''), 'Phone number is required');
      expect(Validators.validatePhone(null), 'Phone number is required');
    });

    test('Invalid phone format should return error', () {
      expect(Validators.validatePhone('123'), 'Please enter a valid phone number');
      expect(Validators.validatePhone('abc1234567'), 'Please enter a valid phone number');
    });
  });

  group('Date of Birth Validation Tests', () {
    test('Valid date should return null', () {
      expect(Validators.validateDateOfBirth('01/02/1986'), null);
      expect(Validators.validateDateOfBirth('31/12/2000'), null);
    });

    test('Empty date should return error', () {
      expect(Validators.validateDateOfBirth(''), 'Date of birth is required');
      expect(Validators.validateDateOfBirth(null), 'Date of birth is required');
    });

    test('Invalid date format should return error', () {
      expect(Validators.validateDateOfBirth('2000-01-01'), 'Please enter date in DD/MM/YYYY format');
      expect(Validators.validateDateOfBirth('1/2/2000'), 'Please enter date in DD/MM/YYYY format');
      expect(Validators.validateDateOfBirth('invalid'), 'Please enter date in DD/MM/YYYY format');
    });
  });

  group('Customer ID Validation Tests', () {
    test('Valid customer ID should return null', () {
      expect(Validators.validateCustomerId('22223311111'), null);
      expect(Validators.validateCustomerId('12345678'), null);
    });

    test('Empty customer ID should return error', () {
      expect(Validators.validateCustomerId(''), 'Customer ID is required');
      expect(Validators.validateCustomerId(null), 'Customer ID is required');
    });

    test('Short customer ID should return error', () {
      expect(Validators.validateCustomerId('1234567'), 'Customer ID must be at least 8 characters long');
    });
  });

  group('Required Field Validation Tests', () {
    test('Valid value should return null', () {
      expect(Validators.validateRequired('value', 'Field'), null);
    });

    test('Empty value should return error with field name', () {
      expect(Validators.validateRequired('', 'Username'), 'Username is required');
      expect(Validators.validateRequired(null, 'Email'), 'Email is required');
    });
  });
}
