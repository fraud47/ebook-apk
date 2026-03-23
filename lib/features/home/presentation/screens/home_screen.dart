import 'package:auto_route/auto_route.dart';
import 'package:chipper/features/home/domain/models/book_item.dart';
import 'package:chipper/features/home/presentation/widgets/book_section.dart';
import 'package:chipper/features/home/presentation/widgets/genre_list.dart';
import 'package:chipper/features/home/presentation/widgets/section_header.dart';
import 'package:chipper/routes/app_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import '../screens/explore_screen.dart';
import '../screens/settings_screen.dart';

import '../widgets/purchased_view.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const _HomeContent(),
    const ExploreScreen(),
    const Center(child: Text('Wishlist')),
    const PurchasedView(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    bool showMainAppBar = _currentIndex == 0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: showMainAppBar
          ? AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leadingWidth: 120,
              leading: Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.book,
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Chipper',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () => context.router.push(const SearchRoute()),
                  icon: const HugeIcon(
                    icon: HugeIcons.strokeRoundedSearch01,
                    strokeWidth: 2,
                  ),
                ),
                IconButton(
                  onPressed: () =>
                      context.router.push(const NotificationsRoute()),
                  icon: const HugeIcon(
                    icon: HugeIcons.strokeRoundedNotification01,
                    strokeWidth: 2,
                  ),
                ),
                const SizedBox(width: 8),
              ],
            )
          : null,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Theme.of(context).colorScheme.secondary,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: HugeIcon(icon: HugeIcons.strokeRoundedHome01),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: HugeIcon(icon: HugeIcons.strokeRoundedSearch01),
            label: 'Discover',
          ),
          BottomNavigationBarItem(
            icon: HugeIcon(icon: HugeIcons.strokeRoundedFavourite),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: HugeIcon(icon: HugeIcons.strokeRoundedShoppingBag01),
            label: 'Purchased',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          BookSection(
            books: [
              BookItem(
                title: 'BOOK COVER',
                series: 'BUSINESS',
                rating: 4.6,
                price: '7.50',
                imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=400',
              ),
              BookItem(
                title: 'BOOK COVER',
                series: 'BUSINESS',
                rating: 4.7,
                price: '6.99',
                imageUrl: 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=400',
              ),
            ],
            onTap: (book) => context.router.push(EbookDetailsRoute(
              title: book.title,
              author: book.series,
              rating: book.rating,
              price: book.price,
            )),
          ),
          SectionHeader(
            title: 'Explore by Genre',
            onMorePressed: () => context.router.push(const ExploreByGenreRoute()),
          ),
          const GenreList(),
          const SectionHeader(title: 'Recommended For You'),
          BookSection(
            books: [
              BookItem(
                title: 'BOOK COVER',
                series: 'BUSINESS',
                rating: 4.9,
                price: '8.99',
                imageUrl: 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?q=80&w=400',
              ),
              BookItem(
                title: 'BOOK COVER',
                series: 'BUSINESS',
                rating: 4.3,
                price: '11.50',
                imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=400',
              ),
            ],
            onTap: (book) => context.router.push(EbookDetailsRoute(
              title: book.title,
              author: book.series,
              rating: book.rating,
              price: book.price,
            )),
          ),
          const SectionHeader(title: 'On Your Purchased'),
          BookSection(
            books: [
              BookItem(
                title: 'BOOK COVER',
                series: 'BUSINESS',
                rating: 4.3,
                price: 'Purchased',
                imageUrl: 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?q=80&w=400',
              ),
              BookItem(
                title: 'BOOK COVER',
                series: 'BUSINESS',
                rating: 4.4,
                price: 'Purchased',
                imageUrl: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=400',
              ),
            ],
            onTap: (book) => context.router.push(EbookDetailsRoute(
              title: book.title,
              author: book.series,
              rating: book.rating,
              price: book.price,
            )),
          ),
          const SectionHeader(title: 'On Your Wishlist'),
          BookSection(
            books: [
              BookItem(
                title: 'BOOK COVER',
                series: 'BUSINESS',
                rating: 4.8,
                price: '14.99',
                imageUrl: 'https://images.unsplash.com/photo-1511108690759-0013d1cae1d0?q=80&w=400',
              ),
              BookItem(
                title: 'BOOK COVER',
                series: 'BUSINESS',
                rating: 4.9,
                price: '12.99',
                imageUrl: 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?q=80&w=400',
              ),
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
    );
  }
}
