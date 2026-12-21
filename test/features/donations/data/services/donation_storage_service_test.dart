import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shareplate/features/donations/data/models/donation_model.dart';
import 'package:shareplate/features/donations/data/services/donation_storage_service.dart';

void main() {
  group('DonationStorageService', () {
    late DonationStorageService storageService;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      storageService = DonationStorageService();
    });

    final donation = DonationModel(
      id: 'donation-1',
      foodName: 'Bread',
      description: 'Fresh bread',
      quantity: '5 loaves',
      location: 'Witbank',
      availableUntil: DateTime(2026, 12, 25),
    );

    test('returns an empty list when no donations are saved', () async {
      final donations = await storageService.getDonations();

      expect(donations, isEmpty);
    });

    test('saves and retrieves a donation', () async {
      await storageService.saveDonation(donation);

      final donations = await storageService.getDonations();

      expect(donations.length, 1);
      expect(donations.first.foodName, 'Bread');
      expect(donations.first.quantity, '5 loaves');
      expect(donations.first.location, 'Witbank');
    });

    test('saves multiple donations', () async {
      await storageService.saveDonation(donation);

      final secondDonation = DonationModel(
        id: 'donation-2',
        foodName: 'Rice',
        description: 'Uncooked rice',
        quantity: '2 packets',
        location: 'Emalahleni',
        availableUntil: DateTime(2026, 12, 26),
      );

      await storageService.saveDonation(secondDonation);

      final donations = await storageService.getDonations();

      expect(donations.length, 2);
      expect(donations[0].foodName, 'Bread');
      expect(donations[1].foodName, 'Rice');
    });
  });
}
