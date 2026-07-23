import 'package:flutter/material.dart';
import 'core/constants/app_colors.dart';
import 'features/home/screens/home_screen.dart';

class RockSeverApp extends StatelessWidget {
  const RockSeverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock Sever',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ThemeData.dark().colorScheme.copyWith(
              primary: AppColors.primary,
              secondary: AppColors.accent,
            ),
      ),
      home: const HomeScreen(),
    );
  }
}
