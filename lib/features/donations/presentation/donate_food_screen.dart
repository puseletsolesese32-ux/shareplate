import 'package:flutter/material.dart';
import 'add_donation_screen.dart';
import '../../../core/theme/app_theme.dart';

class DonateFoodScreen extends StatelessWidget {
  const DonateFoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Donate Food')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.volunteer_activism,
              size: 64,
              color: AppTheme.primaryGreen,
            ),
            const SizedBox(height: 24),
            const Text(
              'Share food. Make a difference.',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Have extra food? Share it with someone who needs it. '
              'Your donation can help reduce food waste and support '
              'your community.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AddDonationScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Food Donation'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
