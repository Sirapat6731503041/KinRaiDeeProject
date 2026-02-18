// app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ใช้ package:kin_rai_dee แทน lib/
import 'package:kin_rai_dee/features/home/screens/home_screen.dart';
import 'package:kin_rai_dee/features/my_menu/screens/my_menu_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/menu', builder: (context, state) => const MyMenuScreen()),
  ],
);
