import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/character_model.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class CharacterCard extends StatelessWidget {
  final Character character;

  const CharacterCard({super.key, required this.character});

  // Función auxiliar para definir el color del estado (Vivo/Muerto)
  Color _getStatusColor(String status) {
    if (status == 'Alive') return Colors.greenAccent;
    if (status == 'Dead') return Colors.redAccent;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navegamos a la pantalla de detalles y pasamos el objeto character
        Navigator.pushNamed(context, AppRoutes.details, arguments: character);
      },
      child: Card(
        clipBehavior:
            Clip.antiAlias, // Para que la imagen respete los bordes redondeados
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              // Usamos CachedNetworkImage para mejor rendimiento
              child: CachedNetworkImage(
                imageUrl: character.image,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(
                    color: AppTheme.primaryColor,
                  ),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    character.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppTheme.textColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.circle,
                        size: 10,
                        color: _getStatusColor(character.status),
                      ),
                      const SizedBox(width: 6),
                      Text('${character.status} - ${character.species}'),
                    ],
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
