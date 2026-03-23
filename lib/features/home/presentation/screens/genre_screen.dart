import 'package:auto_route/auto_route.dart';
import 'package:chipper/features/home/domain/models/book_item.dart';
import 'package:flutter/material.dart';

@RoutePage()
class GenreScreen extends StatelessWidget {
  final String genreName;
  const GenreScreen({super.key, required this.genreName});

  @override
  Widget build(BuildContext context) {
    // Mock books for the genre
    final List<BookItem> books = [
      BookItem(title: 'Reign of Blood', series: 'Quinn Loftis', rating: 4.9, price: '6.99', imageUrl: 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?q=80&w=400'),
      BookItem(title: 'The Marriage List', series: 'Ella Quinn', rating: 4.8, price: '10.50', imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=400'),
      BookItem(title: 'Keeper of Secrets', series: 'Denise Grover Swank', rating: 4.5, price: '11.50', imageUrl: 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=400'),
      BookItem(title: 'The Valentine\'s Hate', series: 'Sidney Halston', rating: 4.4, price: '9.99', imageUrl: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=400'),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(genreName),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.tune)),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Show in',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.grid_view, color: Colors.orange),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.view_headline, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.6,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            image: NetworkImage(book.imageUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      book.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          book.rating.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '\$${book.price}',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
