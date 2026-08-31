import 'package:flutter/material.dart';

class CheckInScreen extends StatelessWidget {
  const CheckInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How would you like to check in?',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Choose one option below',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 48),
            _buildCheckInOption(
              context,
              icon: Icons.qr_code_scanner,
              title: 'Scan ABHA QR code',
              subtitle: 'Fastest way to check in',
              color: Colors.blue.shade50,
              iconColor: Colors.blue.shade700,
              onTap: () => Navigator.pushNamed(context, '/privacy'),
            ),
            const SizedBox(height: 16),
            _buildCheckInOption(
              context,
              icon: Icons.fingerprint,
              title: 'Enter ABHA ID',
              subtitle: 'Type your 14-digit ID',
              color: Colors.teal.shade50,
              iconColor: Colors.teal.shade700,
              onTap: () => Navigator.pushNamed(context, '/privacy'),
            ),
            const SizedBox(height: 16),
            _buildCheckInOption(
              context,
              icon: Icons.perm_identity,
              title: 'Aadhaar lookup',
              subtitle: 'Find your record by Aadhaar',
              color: Colors.orange.shade50,
              iconColor: Colors.orange.shade700,
              onTap: () => Navigator.pushNamed(context, '/privacy'),
            ),
            const SizedBox(height: 16),
            _buildCheckInOption(
              context,
              icon: Icons.person_add_alt_1,
              title: 'New patient',
              subtitle: 'First time here? Register now',
              color: Colors.purple.shade50,
              iconColor: Colors.purple.shade700,
              onTap: () => Navigator.pushNamed(context, '/privacy'),
            ),
            const Spacer(),
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'Assisted by a family member? Tap here',
                  style: TextStyle(fontSize: 18, decoration: TextDecoration.underline),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckInOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      color: color,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: Colors.white,
          child: Icon(icon, size: 32, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 18),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
