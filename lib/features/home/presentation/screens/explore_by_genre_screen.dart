import 'package:auto_route/auto_route.dart';
import 'package:chipper/routes/app_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class ExploreByGenreScreen extends StatelessWidget {
  const ExploreByGenreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final genres = [
      {
        'name': 'Romance',
        'image':
            'https://images.unsplash.com/photo-1518199266791-5375a83190b7?q=80&w=400',
      },
      {
        'name': 'Thriller',
        'image':
            'https://images.unsplash.com/photo-1509248961158-e54f6934749c?q=80&w=400',
      },
      {
        'name': 'Inspiration',
        'image':
            'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=400',
      },
      {
        'name': 'Fantasy',
        'image':
            'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?q=80&w=400',
      },
      {
        'name': 'Sci-Fi',
        'image':
            'https://images.unsplash.com/photo-1451187580459-43490279c0fa?q=80&w=400',
      },
      {
        'name': 'Horror',
        'image':
            'https://images.unsplash.com/photo-1505635330303-319530796671?q=80&w=400',
      },
      {
        'name': 'Mystery',
        'image':
            'https://images.unsplash.com/photo-1585862707471-7843328329b3?q=80&w=400',
      },
      {
        'name': 'Psychology',
        'image':
            'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=400',
      },
      {
        'name': 'Comedy',
        'image':
            'https://images.unsplash.com/photo-1527224857853-eb3ecffac5c0?q=80&w=400',
      },
      {
        'name': 'Action',
        'image':
            'https://images.unsplash.com/photo-1534447677768-be436bb09401?q=80&w=400',
      },
      {
        'name': 'Adventure',
        'image':
            'https://images.unsplash.com/photo-1502134249126-9f3755a50d78?q=80&w=400',
      },
      {
        'name': 'Comics',
        'image':
            'https://images.unsplash.com/photo-1542010589005-d1eabbfa2642?q=80&w=400',
      },
      {
        'name': 'Children\'s',
        'image':
            'https://images.unsplash.com/photo-1472162072942-cd5147eb3902?q=80&w=400',
      },
      {
        'name': 'Art & Photography',
        'image':
            'https://images.unsplash.com/photo-1460661419201-fd4cecdf8a8b?q=80&w=400',
      },
      {
        'name': 'Food & Drink',
        'image':
            'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?q=80&w=400',
      },
      {
        'name': 'Biography',
        'image':
            'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=400',
      },
    ];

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
          'Explore by Genre',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.black),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
        ),
        itemCount: genres.length,
        itemBuilder: (context, index) {
          final genre = genres[index];
          return _GenreCard(name: genre['name']!, imageUrl: genre['image']!);
        },
      ),
    );
  }
}

class _GenreCard extends StatelessWidget {
  final String name;
  final String imageUrl;

  const _GenreCard({required this.name, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.router.push(GenreRoute(genreName: name)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.3),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
