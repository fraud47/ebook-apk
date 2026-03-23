import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:chipper/features/home/domain/models/book_item.dart';
import 'package:chipper/features/home/presentation/widgets/book_section.dart';
import 'package:chipper/routes/app_route.dart';

@RoutePage()
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 150,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Row(
            children: [
              Icon(
                Icons.book_outlined,
                color: Colors.orange.shade700,
                size: 28,
              ),
              const SizedBox(width: 8),
              const Text(
                'Discover',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const HugeIcon(
              icon: HugeIcons.strokeRoundedSearch01,
              strokeWidth: 2,
              color: Colors.black,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _DiscoverSectionHeader(title: 'Top Charts'),
            BookSection(
              books: [
                BookItem(title: 'Harry Potter and the Deathly Hallows', series: 'J.K. ROWLING', rating: 4.7, price: '9.99', imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=400'),
                BookItem(title: 'A Court of Thorns & Roses Book 1', series: 'SARAH J. MAAS', rating: 4.6, price: '6.50', imageUrl: 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?q=80&w=400'),
              ],
              onTap: (book) => context.router.push(EbookDetailsRoute(
                title: book.title,
                author: book.series,
                rating: book.rating,
                price: book.price,
              )),
            ),
            const _DiscoverSectionHeader(title: 'Top Selling'),
            BookSection(
              books: [
                BookItem(title: 'The Batman Who Laughs: Issues 1-7', series: 'SCOTT SNYDER', rating: 4.3, price: '10.44', imageUrl: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=400'),
                BookItem(title: 'Game of Thrones: A Song of Ice & Fire', series: 'GEORGE R. R. MARTIN', rating: 4.4, price: '7.79', imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=400'),
              ],
              onTap: (book) => context.router.push(EbookDetailsRoute(
                title: book.title,
                author: book.series,
                rating: book.rating,
                price: book.price,
              )),
            ),
            const _DiscoverSectionHeader(title: 'Top Free'),
            BookSection(
              books: [
                BookItem(title: 'Alpha Magic: Reverse Harem Paranormal', series: 'AMELIA SHAW', rating: 4.4, price: 'Free', imageUrl: 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=400'),
                BookItem(title: 'Taken by the Dragon King', series: 'AMELIA SHAW', rating: 4.6, price: 'Free', imageUrl: 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?q=80&w=400'),
              ],
              onTap: (book) => context.router.push(EbookDetailsRoute(
                title: book.title,
                author: book.series,
                rating: book.rating,
                price: book.price,
              )),
            ),
            const _DiscoverSectionHeader(title: 'Top New Releases'),
            BookSection(
              books: [
                BookItem(title: 'Song of Silver. Flame Like Night', series: 'AMELIA SHAW', rating: 4.9, price: '12.00', imageUrl: 'https://images.unsplash.com/photo-1511108690759-0013d1cae1d0?q=80&w=400'),
                BookItem(title: 'Son of the Poison Rose: A Kagen a Da...', series: 'JONATHAN MABERRY', rating: 4.8, price: '8.50', imageUrl: 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?q=80&w=400'),
              ],
              onTap: (book) => context.router.push(EbookDetailsRoute(
                title: book.title,
                author: book.series,
                rating: book.rating,
                price: book.price,
              )),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _DiscoverSectionHeader extends StatelessWidget {
  final String title;

  const _DiscoverSectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(
            Icons.arrow_forward,
            color: Colors.orange.shade700,
            size: 20,
          ),
        ],
      ),
    );
  }
}
