import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_colors.dart';
import 'features/trips/presentation/screens/trips_list_screen.dart';

void main() {
  runApp(const ProviderScope(child: TripsViewerApp()));
}

class TripsViewerApp extends StatelessWidget {
  const TripsViewerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trips Viewer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          secondary: AppColors.accent,
          surface: AppColors.cardBackground,
          background: AppColors.background,
          onPrimary: AppColors.background,
          onSecondary: AppColors.background,
          onSurface: AppColors.primaryText,
          onBackground: AppColors.primaryText,
        ),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          foregroundColor: AppColors.primaryText,
        ),
        useMaterial3: true,
      ),
      home: const TripsListScreen(),
    );
  }
}
