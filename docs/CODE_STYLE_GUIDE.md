# Code Style Guide

Dart and Flutter code style guidelines for the DryFruit Marketplace project.

## General Principles

- Follow [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Use [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)
- Consistency over personal preference
- Code is read more than written

## Naming Conventions

### Classes & Types
- Use UpperCamelCase
- Descriptive, noun-based names

```dart
class ProductCard extends StatelessWidget { }
class ShoppingCart { }
class AuthProvider { }
enum ProductCategory { electronics, clothing, food }
```

### Variables & Parameters
- Use lowerCamelCase
- Descriptive names

```dart
final String productName = 'Almonds';
int itemCount = 0;
const double itemPrice = 299.99;

void calculateTotal(double itemPrice, int quantity) { }
```

### Constants
- Use lowerCamelCase with `const` keyword
- Or use `static const` in classes

```dart
const String appName = 'DryFruit Marketplace';
const double defaultPadding = 16.0;

class Constants {
  static const String apiBaseUrl = 'https://api.example.com';
  static const Duration apiTimeout = Duration(seconds: 30);
}
```

### Files
- Use snake_case
- Descriptive names

```
lib/screens/home_screen.dart
lib/models/product_model.dart
lib/providers/auth_provider.dart
lib/services/api_service.dart
lib/widgets/custom_button.dart
```

## Code Structure

### File Order
1. Imports
2. Constants
3. Main class/function
4. Helper methods
5. Enums (if small)

```dart
import 'package:flutter/material.dart';
import 'package:dryfruit_marketplace/models/product.dart';

const double _defaultPadding = 16.0;

class ProductCard extends StatelessWidget {
  const ProductCard({Key? key, required this.product}) : super(key: key);

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: _buildContent(),
    );
  }

  Widget _buildContent() => Column(
    children: [...],
  );
}
```

### Imports
- Dart imports first
- Package imports second
- Project imports last
- Use relative imports for project files

```dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../services/api_service.dart';
```

## Widget Guidelines

### StatelessWidget
Use for widgets that don't change state.

```dart
class ProductCard extends StatelessWidget {
  const ProductCard({Key? key, required this.product}) : super(key: key);

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Text(product.name),
          Text('₹${product.price}'),
        ],
      ),
    );
  }
}
```

### StatefulWidget
Use for widgets that manage local state.

```dart
class CounterWidget extends StatefulWidget {
  const CounterWidget({Key? key}) : super(key: key);

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: $_counter'),
        ElevatedButton(
          onPressed: () => setState(() => _counter++),
          child: const Text('Increment'),
        ),
      ],
    );
  }
}
```

### Const Constructors
Always use `const` for widget constructors when possible.

```dart
// Good
const SizedBox(height: 16.0)
Container(
  child: const Text('Hello'),
)

// Avoid
SizedBox(height: 16.0)
Container(
  child: Text('Hello'),
)
```

## Formatting

### Indentation
- Use 2 spaces (Flutter standard)
- Enabled in VS Code `.vscode/settings.json`

### Line Length
- Aim for 80 characters
- Maximum 120 characters
- Use trailing comma to auto-format long lines

```dart
// Auto-formats to multiple lines due to trailing comma
Widget build(BuildContext context) => Scaffold(
  appBar: AppBar(
    title: const Text('Products'),
  ),
  body: ListView(
    children: [...],
  ),
);
```

### Spacing
- One blank line between methods
- One blank line between groups of related properties

```dart
class Product {
  // Properties grouped by type
  final String id;
  final String name;
  final String description;

  final double price;
  final double discount;

  final int stockCount;
  final DateTime createdAt;

  // Constructor
  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discount = 0,
    required this.stockCount,
    required this.createdAt,
  });

  // Methods
  double get discountedPrice => price * (1 - discount / 100);

  bool get isInStock => stockCount > 0;

  Product copyWith({
    String? name,
    double? price,
  }) => Product(
    id: id,
    name: name ?? this.name,
    description: description,
    price: price ?? this.price,
    discount: discount,
    stockCount: stockCount,
    createdAt: createdAt,
  );
}
```

## Comments

### Documentation Comments
Use `///` for public API documentation.

```dart
/// Calculates the total price with discount.
///
/// Returns the final price after applying [discount] percentage.
/// Throws [ArgumentError] if price or discount is negative.
double calculateFinalPrice(double price, double discount) {
  if (price < 0 || discount < 0) {
    throw ArgumentError('Price and discount must be non-negative');
  }
  return price * (1 - discount / 100);
}
```

### Implementation Comments
Use `//` for explaining complex logic.

```dart
// Calculate base total
double baseTotal = items.fold(0, (sum, item) => sum + item.price);

// Apply discount percentage
double discountAmount = baseTotal * (discountPercent / 100);

// Final price
double finalPrice = baseTotal - discountAmount;
```

### Avoid
- Commented-out code (use version control instead)
- Obvious comments

```dart
// Bad
// Increment counter
_counter++

// Good
_counter++ // Reset on Sunday to start fresh week
```

## Null Safety

### Use Null-Safety Features
- Mark nullable types with `?`
- Use null-coalescing operators `??`
- Use null-aware operators `?.`, `?[]`

```dart
// Define nullable vs non-nullable
String name = 'Product'; // Non-nullable
String? description; // Nullable (can be null)

// Use null-awareness
name.length; // OK, name is non-null
description?.length; // OK, safely access if not null

// Use null-coalescing
final displayName = description ?? 'No description available';

// Safe navigation
user?.profile?.avatarUrl
```

### Assertions for Development
Use assertions to catch null issues during development.

```dart
assert(price > 0, 'Price must be positive');
assert(product != null, 'Product cannot be null');
```

## Error Handling

### Use Try-Catch for Predictable Errors
```dart
try {
  final response = await _apiService.getProducts();
  // Process response
} on SocketException {
  // Handle network error
  _showErrorDialog('Network error. Check your connection.');
} on TimeoutException {
  // Handle timeout
  _showErrorDialog('Request timed out. Please try again.');
} catch (e) {
  // Handle unexpected errors
  _showErrorDialog('An error occurred: $e');
}
```

## Performance

### Avoid Rebuilds
- Use `const` constructors
- Use `const` widgets when appropriate
- Minimize state changes

```dart
// Good - constant values
const Padding(
  padding: EdgeInsets.all(16.0),
  child: Text('Hello'),
)

// Avoid - creates new object each build
Padding(
  padding: EdgeInsets.all(16.0),
  child: const Text('Hello'),
)
```

### Use ListView.builder for Long Lists
```dart
// Good - lazy builds
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ProductCard(
    product: items[index],
  ),
)

// Avoid - builds all at once
ListView(
  children: items.map((p) => ProductCard(product: p)).toList(),
)
```

## Testing

### Test Names
- Descriptive, explain what is being tested
- Use `test()` for unit tests, `testWidgets()` for widget tests

```dart
test('calculateFinalPrice returns correct discounted price', () {
  expect(
    calculateFinalPrice(100, 10),
    equals(90),
  );
});

testWidgets('ProductCard displays product name', (tester) async {
  await tester.pumpWidget(MaterialApp(
    home: ProductCard(product: testProduct),
  ));

  expect(find.text('Almonds'), findsOneWidget);
});
```

### Arrange-Act-Assert Pattern
```dart
test('shopping cart total calculation', () {
  // Arrange
  final cart = ShoppingCart();
  cart.addItem(Product(id: '1', name: 'Almonds', price: 100));
  cart.addItem(Product(id: '2', name: 'Cashews', price: 200));

  // Act
  final total = cart.calculateTotal();

  // Assert
  expect(total, equals(300));
});
```

## Linting

### Run Analyzer
```bash
flutter analyze
```

Linter rules configured in `analysis_options.yaml`.

### Fix Warnings
- Treat warnings as errors
- Use `dart fix` to auto-fix common issues

```bash
dart fix --apply
```

---

**Remember**: Write code for humans first, machines second.
Consistency and readability are more important than cleverness.

For more details, see:
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)
- [Dart Analysis Options](https://dart.dev/guides/language/analysis-options)
