import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../donations/data/models/donation_model.dart';
import '../../donations/data/services/donation_storage_service.dart';

class FoodDiscoveryScreen extends StatefulWidget {
  const FoodDiscoveryScreen({super.key});

  @override
  State<FoodDiscoveryScreen> createState() => _FoodDiscoveryScreenState();
}

class _FoodDiscoveryScreenState extends State<FoodDiscoveryScreen> {
  final DonationStorageService _storageService = DonationStorageService();

  final TextEditingController _searchController = TextEditingController();

  late Future<List<DonationModel>> _donationsFuture;

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadDonations();
  }

  void _loadDonations() {
    _donationsFuture = _storageService.getDonations();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DonationModel> _filterDonations(List<DonationModel> donations) {
    if (_searchQuery.isEmpty) {
      return donations;
    }

    return donations.where((donation) {
      return donation.foodName.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          donation.location.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Find Food')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.restaurant,
              size: 64,
              color: AppTheme.primaryGreen,
            ),
            const SizedBox(height: 24),
            const Text(
              'Available Food',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Find food shared by people and businesses in your community.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for food or location...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                        icon: const Icon(Icons.clear),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.trim();
                });
              },
            ),
            const SizedBox(height: 24),
            Expanded(
              child: FutureBuilder<List<DonationModel>>(
                future: _donationsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        'Could not load food donations. Please try again.',
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  final donations = _filterDonations(snapshot.data ?? []);

                  if (donations.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.no_food_outlined,
                            size: 56,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _searchQuery.isEmpty
                                ? 'No food available right now.'
                                : 'No matching food found.',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Please check again later.',
                            style: TextStyle(color: Colors.black54),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    itemCount: donations.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final donation = donations[index];

                      return Card(
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.fastfood,
                                    color: AppTheme.primaryGreen,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      donation.foodName,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(donation.description),
                              const SizedBox(height: 12),
                              Text('Quantity: ${donation.quantity}'),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(child: Text(donation.location)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Available until: '
                                '${donation.availableUntil.day}/'
                                '${donation.availableUntil.month}/'
                                '${donation.availableUntil.year}',
                                style: const TextStyle(color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
