import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RememberMeCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  const RememberMeCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CupertinoCheckbox(
          value: value,
          onChanged: (bool? newValue) => onChanged(newValue),
          activeColor: Theme.of(context).colorScheme.primary,
        ),
        const Text('Remember me'),
      ],
    );
  }
}

