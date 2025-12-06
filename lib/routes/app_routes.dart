import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/details_screen.dart';
import '../screens/about_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String details = '/details';
  static const String about = '/about';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const HomeScreen(),
      details: (context) => const DetailsScreen(),
      about: (context) => const AboutScreen(),
    };
  }
}
