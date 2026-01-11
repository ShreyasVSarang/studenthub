import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/signup_screen.dart';
import '../../features/onboarding/screens/identity_screen.dart';
import '../../features/onboarding/screens/expertise_screen.dart';
import '../../features/home/screens/home_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/identity',
      builder: (context, state) => const IdentityScreen(),
    ),
    GoRoute(
      path: '/expertise',
      builder: (context, state) => const ExpertiseScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeShell(),
    ),
  ],
  redirect: (context, state) {
    final user = FirebaseAuth.instance.currentUser;
    final location = state.matchedLocation;

    final isAuthRoute = location == '/login' || location == '/signup';

    // Not logged in → force login (except splash)
    if (user == null && location != '/' && !isAuthRoute) {
      return '/login';
    }

    // Logged in → block login/signup
    if (user != null && isAuthRoute) {
      return '/home';
    }

    return null;
  },
);
