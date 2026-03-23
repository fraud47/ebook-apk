import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:chipper/shared/theme/test_styles.dart';

@RoutePage()
class AddAddressScreen extends StatefulWidget {
  static const routeName = '/addAddress';
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  String selectedLabel = 'Home';
  bool isPrimary = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => context.router.pop(),
                      icon: const Icon(Icons.arrow_back),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Add new address',
                      style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade100),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.location_on, color: Colors.red),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Kartasura',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Jalan brigden Jenderal Katamso, Mjosongo Surakarta city, central java, Indonesia',
                              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.secondary),
                            ),
                          ],
                        ),
                      ),
                      const Icon(CupertinoIcons.pencil, color: Colors.grey, size: 20),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _DetailsTile(
                  icon: CupertinoIcons.building_2_fill,
                  label: 'Near Kartasura Coffee shop',
                ),
                const SizedBox(height: 16),
                _DetailsTile(
                  icon: CupertinoIcons.person,
                  label: 'Adi Hidayat',
                  trailing: const Icon(CupertinoIcons.person_crop_circle_fill_badge_checkmark, size: 16, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                _DetailsTile(
                  icon: Icons.phone,
                  label: '+1 938 756 878',
                  prefixEmoji: '🇬🇧',
                ),
                const SizedBox(height: 24),
                Text(
                  'Address Label',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _LabelChip(
                      label: 'Home',
                      icon: Icons.home,
                      isSelected: selectedLabel == 'Home',
                      onTap: () => setState(() => selectedLabel = 'Home'),
                    ),
                    _LabelChip(
                      label: 'Work',
                      icon: Icons.work,
                      isSelected: selectedLabel == 'Work',
                      onTap: () => setState(() => selectedLabel = 'Work'),
                    ),
                    _LabelChip(
                      label: 'Family',
                      icon: Icons.people,
                      isSelected: selectedLabel == 'Family',
                      onTap: () => setState(() => selectedLabel = 'Family'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Address name',
                    prefixIcon: const Icon(CupertinoIcons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey.shade200),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Set as primary address',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    CupertinoSwitch(
                      value: isPrimary,
                      onChanged: (val) => setState(() => isPrimary = val),
                      activeColor: theme.colorScheme.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => context.router.pop(),
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? prefixEmoji;
  final Widget? trailing;

  const _DetailsTile({
    required this.icon,
    required this.label,
    this.prefixEmoji,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 20),
          const SizedBox(width: 12),
          if (prefixEmoji != null) ...[
            Text(prefixEmoji!, style: const TextStyle(fontSize: 14)),
            const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey),
            const SizedBox(width: 12),
            Container(width: 1, height: 16, color: Colors.grey.shade300),
            const SizedBox(width: 12),
          ],
          Expanded(child: Text(label)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _LabelChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _LabelChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: isSelected ? primaryColor : Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.green,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
