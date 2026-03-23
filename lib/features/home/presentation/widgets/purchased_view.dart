import 'package:auto_route/auto_route.dart';
import 'package:chipper/features/home/domain/models/book_item.dart';
import 'package:chipper/features/home/presentation/widgets/business_book_cover.dart';
import 'package:chipper/routes/app_route.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class PurchasedView extends StatelessWidget {
  const PurchasedView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<BookItem> purchasedBooks = [
      BookItem(title: 'Harry Potter and the Deathly Hallows', series: 'J.K. ROWLING', rating: 4.9, price: 'Purchased', imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=400'),
      BookItem(title: 'Harry Potter and the Half-Blood Prince', series: 'J.K. ROWLING', rating: 4.8, price: 'Purchased', imageUrl: 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?q=80&w=400'),
      BookItem(title: 'Harry Potter and the Order of the Phoenix', series: 'J.K. ROWLING', rating: 4.9, price: 'Purchased', imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=400'),
      BookItem(title: 'Harry Potter and the Goblet of Fire', series: 'J.K. ROWLING', rating: 4.7, price: 'Purchased', imageUrl: 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=400'),
      BookItem(title: 'Harry Potter and the Prisoner of Azkaban', series: 'J.K. ROWLING', rating: 4.8, price: 'Purchased', imageUrl: 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?q=80&w=400'),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.book, color: Colors.orange, size: 20),
          ),
        ),
        title: const Text(
          'Purchased',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedSearch01, color: Colors.black, strokeWidth: 2),
          ),
          IconButton(
            onPressed: () {},
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedFilter, color: Colors.black, strokeWidth: 2),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: purchasedBooks.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final book = purchasedBooks[index];
          return _PurchasedBookItem(book: book);
        },
      ),
    );
  }
}

class _PurchasedBookItem extends StatelessWidget {
  final BookItem book;
  const _PurchasedBookItem({required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
       onTap: () => context.router.push(EbookReaderRoute(title: book.title)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            height: 110,
            child: BusinessBookCover(
              title: book.title.split(' ').first,
              subtitle: book.series,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text('${book.rating}', style: const TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(width: 12),
                    if (book.title.contains('Prisoner') || book.title.contains('Hallows'))
                       const Icon(Icons.check_circle, color: Colors.orange, size: 16)
                    else 
                       const Icon(Icons.download_for_offline_outlined, color: Colors.grey, size: 16),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Purchased',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onSelected: (value) {},
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'remove', child: Row(children: [Icon(Icons.delete_outline), SizedBox(width: 8), Text('Remove Download')])),
              const PopupMenuItem(value: 'series', child: Row(children: [Icon(Icons.library_books_outlined), SizedBox(width: 8), Text('View Series')])),
              const PopupMenuItem(value: 'finished', child: Row(children: [Icon(Icons.check_circle_outline), SizedBox(width: 8), Text('Mark as Finished')])),
              const PopupMenuItem(value: 'about', child: Row(children: [Icon(Icons.info_outline), SizedBox(width: 8), Text('About Ebook')])),
            ],
          ),
        ],
      ),
    );
  }
}
