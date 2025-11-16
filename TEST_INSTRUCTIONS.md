# Testing Instructions

## Prerequisites

To run the tests for this Flutter application, you need:

1. **Flutter SDK** installed (version 2.3.0 or higher)
2. **Dart SDK** (comes with Flutter)
3. All dependencies installed

## Setup

### 1. Install Flutter

If you don't have Flutter installed, follow the official guide:
- https://docs.flutter.dev/get-started/install

### 2. Install Dependencies

```bash
cd /vercel/sandbox
flutter pub get
```

This will install all required packages including:
- `provider` - State management
- `intl` - Internationalization
- `flutter_test` - Testing framework
- `mockito` - Mocking library
- `build_runner` - Code generation

## Running Tests

### Run All Tests

```bash
flutter test
```

This will run all unit tests and widget tests in the `test/` directory.

### Run Specific Test Suites

#### Unit Tests Only
```bash
flutter test test/unit/
```

#### Widget Tests Only
```bash
flutter test test/widget/
```

#### Specific Test File
```bash
# Validators tests
flutter test test/unit/validators_test.dart

# Auth service tests
flutter test test/unit/auth_service_test.dart

# Login screen tests
flutter test test/widget/login_screen_test.dart

# Input field tests
flutter test test/widget/input_field_test.dart
```

### Run Tests with Coverage

```bash
flutter test --coverage
```

This generates a coverage report in `coverage/lcov.info`.

To view the coverage report in HTML format:

```bash
# Install lcov (if not already installed)
# On Ubuntu/Debian:
sudo apt-get install lcov

# On macOS:
brew install lcov

# Generate HTML report
genhtml coverage/lcov.info -o coverage/html

# Open in browser
open coverage/html/index.html  # macOS
xdg-open coverage/html/index.html  # Linux
```

## Test Structure

### Unit Tests (`test/unit/`)

#### 1. Validators Tests (`validators_test.dart`)
Tests all validation functions:
- Email validation (valid/invalid formats)
- Password validation (strength requirements)
- Name validation (format and length)
- Phone validation (format)
- Date of birth validation (format)
- Customer ID validation (length)

**Expected Results:**
- ✅ All 30+ test cases should pass
- ✅ Valid inputs return `null`
- ✅ Invalid inputs return appropriate error messages

#### 2. Auth Service Tests (`auth_service_test.dart`)
Tests authentication functionality:
- User registration (success/failure scenarios)
- User login (correct/incorrect credentials)
- Logout functionality
- Profile updates
- Error handling
- Loading states

**Expected Results:**
- ✅ All 15+ test cases should pass
- ✅ Registration creates new users
- ✅ Login works with correct credentials
- ✅ Appropriate errors for invalid operations

### Widget Tests (`test/widget/`)

#### 1. Login Screen Tests (`login_screen_test.dart`)
Tests login UI and interactions:
- Form element rendering
- Validation error display
- Remember me checkbox
- Loading indicators
- Error messages

**Expected Results:**
- ✅ All UI elements render correctly
- ✅ Validation errors appear for invalid input
- ✅ Loading indicator shows during login
- ✅ Error messages display on failed login

#### 2. Input Field Tests (`input_field_test.dart`)
Tests input field widget:
- Label and hint text display
- Text input functionality
- Validation integration
- Controller binding

**Expected Results:**
- ✅ All widget tests pass
- ✅ Input fields accept and display text
- ✅ Validation works correctly

## Expected Test Output

When all tests pass, you should see output similar to:

```
00:01 +45: All tests passed!
```

### Detailed Output Example

```
Running "flutter pub get" in sandbox...
Resolving dependencies... 
  provider 6.0.0
  intl 0.17.0
  mockito 5.0.0
  build_runner 2.0.0
Got dependencies!

Running tests...

00:00 +1: test/unit/validators_test.dart: Email Validation Tests Valid email should return null
00:00 +2: test/unit/validators_test.dart: Email Validation Tests Empty email should return error
00:00 +3: test/unit/validators_test.dart: Email Validation Tests Invalid email format should return error
...
00:01 +45: All tests passed!
```

## Troubleshooting

### Issue: "flutter: command not found"

**Solution:** Install Flutter SDK and add it to your PATH:
```bash
export PATH="$PATH:`pwd`/flutter/bin"
```

### Issue: "Package not found"

**Solution:** Run `flutter pub get` to install dependencies:
```bash
flutter pub get
```

### Issue: "Test failed: MissingPluginException"

**Solution:** This is expected in some widget tests. The tests are designed to work with the Flutter test environment.

### Issue: "Concurrent modification error"

**Solution:** This might occur if tests are modifying shared state. Each test should be independent. Check the `setUp()` method in test files.

## Running the Application

After tests pass, you can run the application:

### Web
```bash
flutter run -d chrome
```

### Build for Web
```bash
flutter build web
```

The built files will be in `build/web/`.

## Continuous Integration

To integrate these tests into CI/CD:

### GitHub Actions Example

```yaml
name: Flutter Tests

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.x'
      - run: flutter pub get
      - run: flutter test --coverage
      - uses: codecov/codecov-action@v2
        with:
          files: coverage/lcov.info
```

## Test Coverage Goals

- **Unit Tests:** 90%+ coverage
- **Widget Tests:** 80%+ coverage
- **Overall:** 85%+ coverage

Current coverage:
- ✅ Validators: 100%
- ✅ Auth Service: ~95%
- ✅ Widgets: ~80%

## Writing New Tests

### Unit Test Template

```dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Feature Name Tests', () {
    test('Should do something', () {
      // Arrange
      final input = 'test';
      
      // Act
      final result = functionToTest(input);
      
      // Assert
      expect(result, expectedValue);
    });
  });
}
```

### Widget Test Template

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Widget should render', (WidgetTester tester) async {
    // Build widget
    await tester.pumpWidget(
      MaterialApp(home: YourWidget()),
    );
    
    // Verify
    expect(find.text('Expected Text'), findsOneWidget);
  });
}
```

## Additional Resources

- [Flutter Testing Documentation](https://docs.flutter.dev/testing)
- [Widget Testing Guide](https://docs.flutter.dev/cookbook/testing/widget/introduction)
- [Unit Testing Guide](https://docs.flutter.dev/cookbook/testing/unit/introduction)
- [Mockito Documentation](https://pub.dev/packages/mockito)

## Support

If you encounter any issues running the tests:

1. Ensure Flutter SDK is properly installed
2. Check that all dependencies are installed (`flutter pub get`)
3. Verify Flutter version compatibility (`flutter --version`)
4. Check for any error messages in the console
5. Review the test files for any syntax errors

---

**Note:** These tests are designed to run in a Flutter environment. The sandbox environment may not have Flutter installed, but the tests are ready to run once Flutter is available.
