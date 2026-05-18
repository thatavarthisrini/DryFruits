import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dryfruit_marketplace/main.dart';

void main() {
  testWidgets('DryFruit app displays title and counter',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DryFruitApp());

    expect(find.text('DryFruit Marketplace'), findsWidgets);
    expect(find.text('Welcome to DryFruit Marketplace'), findsOneWidget);
    expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
    expect(find.text('Button taps: 0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pump();

    expect(find.text('Button taps: 1'), findsOneWidget);
  });
}
