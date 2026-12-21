import 'package:flutter/material.dart';

import '../../donations/presentation/donate_food_screen.dart';
import '../../food_discovery/presentation/food_discovery_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Your Role')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'How would you like to use SharePlate?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DonateFoodScreen()),
                );
              },
              icon: const Icon(Icons.volunteer_activism),
              label: const Text('I want to donate food'),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FoodDiscoveryScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.restaurant),
              label: const Text('I need food'),
            ),
          ],
        ),
      ),
    );
  }
}
