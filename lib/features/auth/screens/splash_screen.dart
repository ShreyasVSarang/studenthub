import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Ensure UI renders first, then decide navigation
    Timer(const Duration(seconds: 2), _handleNavigation);
  }

  void _handleNavigation() {
    if (!mounted) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      context.go('/login');
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),

            // Logo Container
            Center(
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: const Color(0xFF121212),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00E5FF).withOpacity(0.25),
                      blurRadius: 24,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'S',
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF00E5FF),
                    ),
                  ),
                ),
              ),
            ),

            const Spacer(flex: 3),

            // Title
            const Text(
              'CONNECT',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 6,
                color: Color(0xFF00E5FF),
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            const Text(
              'WITH RIGHT MINDS',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 3,
                color: Colors.white54,
              ),
            ),

            const SizedBox(height: 24),

            // Loading Indicator
            Container(
              width: 32,
              height: 2,
              decoration: BoxDecoration(
                color: const Color(0xFF00E5FF),
                borderRadius: BorderRadius.circular(4),
              ),
            ),

            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
