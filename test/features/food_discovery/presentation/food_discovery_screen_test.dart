import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shareplate/features/food_discovery/presentation/food_discovery_screen.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('FoodDiscoveryScreen', () {
    testWidgets('shows empty message when there are no donations', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: FoodDiscoveryScreen()));

      await tester.pumpAndSettle();

      expect(find.text('No food available right now.'), findsOneWidget);
    });

    testWidgets('displays saved food donations', (tester) async {
      SharedPreferences.setMockInitialValues({
        'saved_donations': '''
          [
            {
              "id": "1",
              "foodName": "Bread",
              "description": "Fresh bread",
              "quantity": "5 loaves",
              "location": "Witbank",
              "availableUntil": "2026-12-25T00:00:00.000"
            }
          ]
        ''',
      });

      await tester.pumpWidget(const MaterialApp(home: FoodDiscoveryScreen()));

      await tester.pumpAndSettle();

      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('Fresh bread'), findsOneWidget);
      expect(find.text('Quantity: 5 loaves'), findsOneWidget);
      expect(find.text('Witbank'), findsOneWidget);
    });

    testWidgets('searches donations by food name', (tester) async {
      SharedPreferences.setMockInitialValues({
        'saved_donations': '''
          [
            {
              "id": "1",
              "foodName": "Bread",
              "description": "Fresh bread",
              "quantity": "5 loaves",
              "location": "Witbank",
              "availableUntil": "2026-12-25T00:00:00.000"
            },
            {
              "id": "2",
              "foodName": "Rice",
              "description": "Cooked rice",
              "quantity": "2 containers",
              "location": "Emalahleni",
              "availableUntil": "2026-12-26T00:00:00.000"
            }
          ]
        ''',
      });

      await tester.pumpWidget(const MaterialApp(home: FoodDiscoveryScreen()));

      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Bread');

      await tester.pumpAndSettle();

      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('Rice'), findsNothing);
    });

    testWidgets('searches donations by location', (tester) async {
      SharedPreferences.setMockInitialValues({
        'saved_donations': '''
          [
            {
              "id": "1",
              "foodName": "Bread",
              "description": "Fresh bread",
              "quantity": "5 loaves",
              "location": "Witbank",
              "availableUntil": "2026-12-25T00:00:00.000"
            },
            {
              "id": "2",
              "foodName": "Rice",
              "description": "Cooked rice",
              "quantity": "2 containers",
              "location": "Emalahleni",
              "availableUntil": "2026-12-26T00:00:00.000"
            }
          ]
        ''',
      });

      await tester.pumpWidget(const MaterialApp(home: FoodDiscoveryScreen()));

      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Emalahleni');

      await tester.pumpAndSettle();

      expect(find.text('Rice'), findsOneWidget);
      expect(find.text('Bread'), findsNothing);
    });
  });
}
