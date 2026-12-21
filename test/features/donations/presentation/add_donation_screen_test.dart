import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shareplate/features/donations/presentation/add_donation_screen.dart';
import 'package:shareplate/features/donations/data/services/donation_storage_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('AddDonationScreen', () {
    testWidgets('displays all donation form fields', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: AddDonationScreen()));

      expect(find.text('Food name'), findsOneWidget);
      expect(find.text('Food description'), findsOneWidget);
      expect(find.text('Quantity'), findsOneWidget);
      expect(find.text('Collection location'), findsOneWidget);
      expect(find.text('Submit Donation'), findsOneWidget);
    });

    testWidgets('shows validation errors when fields are empty', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: AddDonationScreen()));

      await tester.tap(find.text('Submit Donation'));
      await tester.pumpAndSettle();

      expect(find.text('Please enter the food name.'), findsOneWidget);
      expect(find.text('Please enter a description.'), findsOneWidget);
      expect(find.text('Please enter the quantity.'), findsOneWidget);
      expect(
        find.text('Please enter the collection location.'),
        findsOneWidget,
      );
    });

    testWidgets('does not save donation without an available date', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: AddDonationScreen()));

      await tester.enterText(find.byType(TextFormField).at(0), 'Bread');
      await tester.enterText(find.byType(TextFormField).at(1), 'Fresh bread');
      await tester.enterText(find.byType(TextFormField).at(2), '5 loaves');
      await tester.enterText(find.byType(TextFormField).at(3), 'Witbank');

      await tester.ensureVisible(find.text('Submit Donation'));
await tester.pumpAndSettle();

await tester.tap(find.text('Submit Donation'));
await tester.pumpAndSettle();
      await tester.pumpAndSettle();

      expect(
        find.text('Please select an available-until date.'),
        findsOneWidget,
      );

      final donations = await DonationStorageService().getDonations();
      expect(donations, isEmpty);
    });
  });
}
