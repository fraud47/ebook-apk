import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../domain/models/book_item.dart';
import '../widgets/search_result_tile.dart';

@RoutePage()
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchResults = [
      BookItem(
        title: 'Harry Potter and the Deathly Hallows: Book 7',
        series: 'J.K. Rowling',
        rating: 4.9,
        price: '\$9.99',
        imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=400',
      ),
      BookItem(
        title: 'Harry Potter and the Half-Blood Prince: Book 6',
        series: 'J.K. Rowling',
        rating: 4.8,
        price: '\$9.99',
        imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=400',
      ),
      BookItem(
        title: 'Harry Potter and the Order of the Phoenix: Book 5',
        series: 'J.K. Rowling',
        rating: 4.9,
        price: '\$9.99',
        imageUrl: 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?q=80&w=400',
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
        title: Container(
          height: 48,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Harry Potter',
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              suffixIcon: Icon(Icons.tune, color: Colors.orange),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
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
                      icon: const Icon(Icons.grid_view_rounded, color: Colors.grey),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.view_list_rounded, color: Colors.orange),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: searchResults.length,
              itemBuilder: (context, index) {
                return SearchResultTile(
                  book: searchResults[index],
                  categories: const ['Fantasy', 'Fiction', 'Mystery'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
