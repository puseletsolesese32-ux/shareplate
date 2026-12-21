import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/donation_model.dart';

class DonationStorageService {
  static const String _donationsKey = 'saved_donations';

  Future<void> saveDonation(DonationModel donation) async {
    final preferences = await SharedPreferences.getInstance();

    final existingDonations = await getDonations();

    existingDonations.add(donation);

    final donationList = existingDonations
        .map((donation) => donation.toMap())
        .toList();

    await preferences.setString(_donationsKey, jsonEncode(donationList));
  }

  Future<List<DonationModel>> getDonations() async {
    final preferences = await SharedPreferences.getInstance();

    final savedData = preferences.getString(_donationsKey);

    if (savedData == null) {
      return [];
    }

    final List<dynamic> decodedData = jsonDecode(savedData);

    return decodedData.map((item) {
      return DonationModel.fromMap(Map<String, dynamic>.from(item as Map));
    }).toList();
  }
}
