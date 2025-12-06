import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/character_model.dart';
import '../theme/app_theme.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  // Widget auxiliar para mostrar filas de información
  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryColor),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppTheme.secondaryTextColor,
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Recibimos el argumento pasado por la navegación
    final Character character =
        ModalRoute.of(context)!.settings.arguments as Character;

    return Scaffold(
      appBar: AppBar(title: Text(character.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              // Animación Hero para la imagen
              tag: character.id,
              child: CachedNetworkImage(
                imageUrl: character.image,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Dossier del Personaje",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const Divider(color: AppTheme.primaryColor),
                  const SizedBox(height: 10),
                  _buildInfoRow(
                    "Especie & Género",
                    '${character.species} (${character.gender})',
                    Icons.pets,
                  ),
                  _buildInfoRow("Estado", character.status, Icons.favorite),
                  _buildInfoRow("Origen", character.originName, Icons.public),
                  _buildInfoRow(
                    "Última Ubicación Conocida",
                    character.locationName,
                    Icons.location_on,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
