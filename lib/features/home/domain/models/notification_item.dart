import 'package:flutter/material.dart';

class NotificationItem {
  final String title;
  final String date;
  final String time;
  final String description;
  final IconData icon;
  final Color iconBgColor;
  final bool isNew;

  NotificationItem({
    required this.title,
    required this.date,
    required this.time,
    required this.description,
    required this.icon,
    required this.iconBgColor,
    this.isNew = false,
  });
}
