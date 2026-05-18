# Testing Guide

Guidelines for writing and running tests in the DryFruit Marketplace project.

## Test Structure

```
test/
├── widget_test.dart          # Widget tests
├── models/                   # Model unit tests
├── services/                 # Service tests
├── integration/              # Integration tests
└── fixtures/                 # Test data
```

## Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage

# Watch mode (re-run on file changes)
flutter test --watch

# Run tests matching pattern
flutter test -k "counter"
```

## Unit Tests

Example unit test for a model:

```dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Product Model', () {
    test('creates instance with correct values', () {
      final product = Product(
        id: '1',
        name: 'Almonds',
        price: 299.99,
      );

      expect(product.id, '1');
      expect(product.name, 'Almonds');
      expect(product.price, 299.99);
    });

    test('copyWith creates new instance with updated values', () {
      final product = Product(id: '1', name: 'Almonds', price: 299.99);
      final updated = product.copyWith(price: 349.99);

      expect(updated.id, product.id);
      expect(updated.price, 349.99);
    });
  });
}
```

## Widget Tests

Example widget test:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HomePage Widget', () {
    testWidgets('displays title', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: HomePage()));

      expect(find.text('DryFruit Marketplace'), findsOneWidget);
    });

    testWidgets('counter increments when tapped', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: HomePage()));

      expect(find.text('0'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
    });
  });
}
```

## Integration Tests

Example integration test:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('DryFruit App Integration Test', () {
    testWidgets('full app flow', (WidgetTester tester) async {
      // Start the app
      await tester.pumpWidget(const DryFruitApp());

      // Verify initial state
      expect(find.byType(HomePage), findsOneWidget);

      // Perform actions
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      // Verify results
      expect(find.text('Button taps: 1'), findsOneWidget);
    });
  });
}
```

## Best Practices

1. **Test One Thing**: Each test should verify a single behavior
2. **Clear Names**: Use descriptive test names
3. **Arrange-Act-Assert**: Structure tests clearly
4. **Mock Dependencies**: Use mock objects for external dependencies
5. **Test Edge Cases**: Include null checks, empty lists, errors
6. **Keep Tests Fast**: Avoid unnecessary delays
7. **Don't Test Framework**: Don't test Flutter internals
8. **Use Groups**: Organize related tests with `group()`

## Test Coverage

Generate coverage report:

```bash
flutter test --coverage
```

View coverage with `lcov`:

```bash
# macOS/Linux
lcov --list coverage/lcov.info

# Generate HTML report
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## Mocking

Using `mockito` for mocking dependencies:

```dart
import 'package:mockito/mockito.dart';

class MockProductRepository extends Mock implements ProductRepository {}

void main() {
  group('ProductService', () {
    test('fetches products from repository', () async {
      final mockRepo = MockProductRepository();
      final service = ProductService(mockRepo);

      when(mockRepo.getProducts()).thenAnswer(
        (_) async => [Product(id: '1', name: 'Almonds', price: 299.99)],
      );

      final products = await service.fetchProducts();

      expect(products.length, 1);
      expect(products[0].name, 'Almonds');
      verify(mockRepo.getProducts()).called(1);
    });
  });
}
```

## Common Assertions

```dart
expect(actual, expected);
expect(actual, equals(expected));
expect(actual, isNotNull);
expect(actual, isNull);
expect(actual, isEmpty);
expect(actual, isNotEmpty);
expect(actual, contains(item));
expect(actual, throwsException);
expect(() => code(), throwsA(isA<CustomException>()));
expect(list, orderedEquals([1, 2, 3]));
expect(string, startsWith('prefix'));
expect(string, endsWith('suffix'));
expect(string, matches(RegExp(r'pattern')));
```

## Resources

- [Flutter Testing Documentation](https://flutter.dev/docs/testing)
- [Unit Testing Guide](https://dart.dev/guides/testing)
- [Widget Testing Guide](https://flutter.dev/docs/testing/unit-tests)
- [Integration Testing](https://flutter.dev/docs/testing/integration-tests)

---

**Remember**: Good tests make refactoring safe and catch regressions early!
