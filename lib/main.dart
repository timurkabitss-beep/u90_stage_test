import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const U90App());
}

class U90App extends StatelessWidget {
  const U90App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'U90 Stage',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}