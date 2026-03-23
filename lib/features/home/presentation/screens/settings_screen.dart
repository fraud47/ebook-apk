import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_tile.dart';
import '../../../../routes/app_route.dart';

@RoutePage()
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {'title': 'Personal Info', 'icon': Icons.person_outline, 'route': const PersonalInfoRoute()},
      {'title': 'My Wallet', 'icon': Icons.account_balance_wallet_outlined},
      {'title': 'My Address', 'icon': Icons.location_on_outlined},
      {'title': 'My Tickets', 'icon': Icons.confirmation_number_outlined},
      {'title': 'App Language', 'icon': Icons.language_outlined},
      {'title': 'Help Center', 'icon': Icons.help_outline},
      {'title': 'Notification Settings', 'icon': Icons.notifications_none},
      {'title': 'Privacy Preferences', 'icon': Icons.privacy_tip_outlined},
      {'title': 'Payment Methods', 'icon': Icons.credit_card_outlined},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ProfileHeader(),
            const SizedBox(height: 24),
            ...menuItems.map(
              (item) => ProfileMenuTile(
                title: item['title'] as String,
                icon: item['icon'] as IconData,
                onTap: () {
                  if (item['route'] != null) {
                    context.router.push(item['route'] as PageRouteInfo);
                  }
                },
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => context.router.replaceAll([const LoginRoute()]),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade100,
                    foregroundColor: Colors.red,
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout),
                      SizedBox(width: 8),
                      Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
