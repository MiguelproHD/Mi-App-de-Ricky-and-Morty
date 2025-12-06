import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const RickAndMortyApp());
}

class RickAndMortyApp extends StatelessWidget {
  const RickAndMortyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rick & Morty Portal', // Nombre único de la App
      theme: AppTheme.darkTheme, // Aplicamos nuestro tema
      initialRoute: AppRoutes.home, // Ruta inicial
      routes: AppRoutes.getRoutes(), // Definición de rutas
    );
  }
}
