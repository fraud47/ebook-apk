import 'package:chipper/shared/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CreateAccountLink extends StatelessWidget {
  final VoidCallback onTap;
  const CreateAccountLink({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: TextStyle(color: Theme.of(context).colorScheme.tertiary),
        ),
        GestureDetector(onTap: onTap, child: Text('Create an account')),
      ],
    );
  }
}
