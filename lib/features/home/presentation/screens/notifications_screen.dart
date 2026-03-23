import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../domain/models/notification_item.dart';
import '../widgets/notification_tile.dart';

@RoutePage()
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      NotificationItem(
        title: 'Security Updates!',
        date: 'Today',
        time: '09:24 AM',
        description: 'Now Erabook has a Two-Factor Authentication. Try it now to make your account more secure.',
        icon: Icons.check_circle_outline,
        iconBgColor: Colors.blue,
        isNew: true,
      ),
      NotificationItem(
        title: 'Multiple Card Features!',
        date: '1 day ago',
        time: '14:43 PM',
        description: 'Now you can also connect Erabook with multiple MasterCard & Visa. Try the service now.',
        icon: Icons.grid_view,
        iconBgColor: Colors.orange,
        isNew: true,
      ),
      NotificationItem(
        title: 'New Updates Available!',
        date: '2 days ago',
        time: '10:29 AM',
        description: 'Update Erabook now to get access to the latest features for easier in buying ebook.',
        icon: Icons.check_circle_outline,
        iconBgColor: Colors.blue,
      ),
      NotificationItem(
        title: 'Your Storage is Almost Full!',
        date: '5 days ago',
        time: '16:52 PM',
        description: 'Your storage is almost full. Delete some items to make more space.',
        icon: Icons.description,
        iconBgColor: Colors.red,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.router.pop(),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        title: const Text(
          'Notification',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: HugeIcon(icon: HugeIcons.strokeRoundedSettings01, strokeWidth: 2),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return NotificationTile(notification: notifications[index]);
        },
      ),
    );
  }
}
