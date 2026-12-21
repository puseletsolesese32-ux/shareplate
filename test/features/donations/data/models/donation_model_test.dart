import 'package:flutter_test/flutter_test.dart';
import 'package:shareplate/features/donations/data/models/donation_model.dart';

void main() {
  group('DonationModel', () {
    final donation = DonationModel(
      id: 'donation-1',
      foodName: 'Bread',
      description: 'Fresh bread',
      quantity: '5 loaves',
      location: 'Witbank',
      availableUntil: DateTime(2026, 12, 25),
    );

    test('converts donation into a map', () {
      final result = donation.toMap();

      expect(result['id'], 'donation-1');
      expect(result['foodName'], 'Bread');
      expect(result['description'], 'Fresh bread');
      expect(result['quantity'], '5 loaves');
      expect(result['location'], 'Witbank');
      expect(
        result['availableUntil'],
        DateTime(2026, 12, 25).toIso8601String(),
      );
    });

    test('creates donation from a map', () {
      final result = DonationModel.fromMap(donation.toMap());

      expect(result.id, donation.id);
      expect(result.foodName, donation.foodName);
      expect(result.description, donation.description);
      expect(result.quantity, donation.quantity);
      expect(result.location, donation.location);
      expect(result.availableUntil, donation.availableUntil);
    });
  });
}
