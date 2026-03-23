import 'package:auto_route/auto_route.dart';
import 'package:chipper/features/home/presentation/widgets/business_book_cover.dart';
import 'package:chipper/features/home/presentation/widgets/payment_success_dialog.dart';
import 'package:flutter/material.dart';

@RoutePage()
class PaymentMethodScreen extends StatelessWidget {
  final String title;
  final String author;
  final double rating;
  final String price;

  const PaymentMethodScreen({
    super.key,
    required this.title,
    required this.author,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.router.maybePop(),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: const Text(
          'Select Payment Method',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add, color: Colors.black),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: _BookInfoCard(
                title: title,
                author: author,
                rating: rating,
                price: price,
              ),
            ),
            const Divider(height: 1),
            _PaymentMethodItem(
              icon: Icons.paypal,
              name: 'PayPal',
              onTap: () => _showSuccessDialog(context),
            ),
            _PaymentMethodItem(
              icon: Icons.account_balance_wallet,
              name: 'Google Pay',
              onTap: () => _showSuccessDialog(context),
            ),
            _PaymentMethodItem(
              icon: Icons.apple,
              name: 'Apple Pay',
              onTap: () => _showSuccessDialog(context),
            ),
            _PaymentMethodItem(
              icon: Icons.credit_card,
              name: '.... .... .... 5567',
              onTap: () => _showSuccessDialog(context),
            ),
            _PaymentMethodItem(
              icon: Icons.credit_card_outlined,
              name: '.... .... .... 8456',
              onTap: () => _showSuccessDialog(context),
            ),
          ],
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => PaymentSuccessDialog(bookTitle: title),
    );
  }
}

class _BookInfoCard extends StatelessWidget {
  final String title;
  final String author;
  final double rating;
  final String price;

  const _BookInfoCard({
    required this.title,
    required this.author,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          height: 110,
          child: BusinessBookCover(
            title: title.split(' ').first,
            subtitle: author,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.orange, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '$rating',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '\$ $price',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                children: const [
                  _MiniGenreChip(label: 'Fantasy'),
                  _MiniGenreChip(label: 'Fiction'),
                  _MiniGenreChip(label: 'Mystery'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MiniGenreChip extends StatelessWidget {
  final String label;
  const _MiniGenreChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.grey, fontSize: 10),
      ),
    );
  }
}

class _PaymentMethodItem extends StatelessWidget {
  final IconData icon;
  final String name;
  final VoidCallback onTap;

  const _PaymentMethodItem({
    required this.icon,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.blue.shade800),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
    );
  }
}
