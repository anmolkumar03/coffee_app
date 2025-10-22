import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_theme.dart';
import 'core/constants.dart';
import 'screens/home_screen.dart';
import 'providers/coffee_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider<CoffeeProvider>(
      // It's better practice to create the provider and then call async methods,
      // rather than calling them inside `create`.
      create: (_) => CoffeeProvider(),
      child: const CoffeeApp(),
    ),
  );
}

class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}
