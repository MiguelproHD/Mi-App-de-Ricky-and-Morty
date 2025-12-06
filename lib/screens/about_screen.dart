import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre los Desarrolladores')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.code, size: 80, color: AppTheme.primaryColor),
              const SizedBox(height: 20),
              const Text(
                'Rick and Morty Portal App',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              const Text(
                'Proyecto Final de Flutter',
                style: TextStyle(color: AppTheme.secondaryTextColor),
              ),
              const SizedBox(height: 40),
              const Divider(),
              const SizedBox(height: 20),

              // Ficha del Desarrollador 1 (REQUISITO CUMPLIDO)
              const CircleAvatar(
                radius: 60,
                backgroundColor: AppTheme.primaryColor,
                // Puedes usar una imagen de internet o un asset local aquí
                // backgroundImage: NetworkImage('TU_ENLACE_IMGUR'),
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: AppTheme.backgroundColor,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Nombre del Estudiante 1',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Desarrollador Móvil',
                style: TextStyle(color: AppTheme.secondaryTextColor),
              ),

              const SizedBox(height: 30),

              // Ficha del Desarrollador 2 (Opcional si es en pareja)
              const CircleAvatar(
                radius: 40,
                backgroundColor: Colors.blueGrey,
                child: Icon(Icons.person_2, size: 40, color: Colors.white),
              ),
              const SizedBox(height: 10),
              const Text(
                'Nombre del Estudiante 2',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
