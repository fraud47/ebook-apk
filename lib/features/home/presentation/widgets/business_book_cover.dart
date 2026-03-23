import 'package:flutter/material.dart';

class BusinessBookCover extends StatelessWidget {
  final String title;
  final String subtitle;
  final String year;

  const BusinessBookCover({
    super.key,
    this.title = 'BOOK COVER',
    this.subtitle = 'BUSINESS',
    this.year = '2025',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 190,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            // Top Right Shapes
            Positioned(
              top: -20,
              right: -20,
              child: Transform.rotate(
                angle: -0.5,
                child: Container(
                  width: 100,
                  height: 60,
                  color: const Color(0xFF23392B), // Dark Green
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: -30,
              child: Transform.rotate(
                angle: -0.5,
                child: Container(
                  width: 100,
                  height: 30,
                  color: const Color(0xFFD4AF37), // Gold/Yellow
                ),
              ),
            ),
            
            // Bottom Left Shapes
            Positioned(
              bottom: -40,
              left: -40,
              child: Transform.rotate(
                angle: -0.5,
                child: Container(
                  width: 150,
                  height: 100,
                  color: const Color(0xFF23392B), // Dark Green
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              left: -30,
              child: Transform.rotate(
                angle: -0.5,
                child: Container(
                  width: 150,
                  height: 40,
                  color: const Color(0xFFD4AF37), // Gold/Yellow
                ),
              ),
            ),
            Positioned(
              bottom: 40,
              left: -50,
              child: Transform.rotate(
                angle: -0.5,
                child: Container(
                  width: 150,
                  height: 20,
                  color: Colors.white.withOpacity(0.3),
                ),
              ),
            ),

            // Center Content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF23392B),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: 1,
                    width: 80,
                    color: const Color(0xFFD4AF37),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFFD4AF37),
                      fontSize: 10,
                      letterSpacing: 4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Right Info
            Positioned(
              bottom: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    year,
                    style: const TextStyle(
                      color: Color(0xFF23392B),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Lorem Ipsum is simply\ndummy text of the...',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 6,
                    ),
                  ),
                ],
              ),
            ),
            
            // Logo text top left
            const Positioned(
              top: 12,
              left: 12,
              child: Text(
                'LOGO',
                style: TextStyle(
                  color: Color(0xFF23392B),
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
