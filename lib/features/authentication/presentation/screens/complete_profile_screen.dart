import 'package:auto_route/auto_route.dart';
import 'package:chipper/routes/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

@RoutePage()
class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.router.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress Bar
              const LinearProgressIndicator(
                value: 0.8,
                backgroundColor: Color(0xFFEEEEEE),
                valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                minHeight: 6,
              ),
              const SizedBox(height: 32),
              
              // Title
              const Row(
                children: [
                  Text(
                    'Complete Your Profile',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text('📋', style: TextStyle(fontSize: 24)),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Don\'t worry, only you can see your personal data. No one else will be able to see it.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 32),
              
              // Avatar Section
              Center(
                child: Stack(
                  children: [
                    const CircleAvatar(
                      radius: 60,
                      backgroundImage: NetworkImage('https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?q=80&w=400'),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              
              // Fields
              const Text('Full Name', style: TextStyle(fontWeight: FontWeight.bold)),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Andrew Ainsley',
                ),
              ),
              const SizedBox(height: 24),
              
              const Text('Phone Number', style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  // Country picker mock
                  const Text('🇬🇧', style: TextStyle(fontSize: 24)),
                  const Icon(Icons.keyboard_arrow_down),
                  const SizedBox(width: 8),
                  Container(width: 1, height: 24, color: Colors.grey.shade300),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: '+1-300-555-0399',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              const Text('Date of Birth', style: TextStyle(fontWeight: FontWeight.bold)),
              const TextField(
                readOnly: true,
                decoration: InputDecoration(
                  hintText: '12/27/1995',
                  suffixIcon: Icon(Icons.calendar_today, color: Colors.orange),
                ),
              ),
              const SizedBox(height: 24),
              
              const Text('Country', style: TextStyle(fontWeight: FontWeight.bold)),
              const TextField(
                readOnly: true,
                decoration: InputDecoration(
                  hintText: 'United States',
                  suffixIcon: Icon(Icons.keyboard_arrow_down, color: Colors.orange),
                ),
              ),
              const SizedBox(height: 48),
              
              // Continue Button
              ElevatedButton(
                onPressed: () => context.router.push(const HomeRoute()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Continue', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
