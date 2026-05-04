import 'package:flutter/material.dart';

import '../data/city_data.dart';
import '../widgets/background_decorations.dart';
import '../widgets/city_hero_image.dart';

class CityDetailScreen extends StatelessWidget {
  const CityDetailScreen({
    super.key,
    required this.cityId,
    required this.username,
  });

  final String cityId; // Id recibido desde la lista para buscar la ciudad.
  final String username; // Usuario logueado mostrado dentro de cada ficha.

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Carga datos de la ciudad seleccionada.
    final city = CityData.byId(cityId);

    return Scaffold(
      appBar: AppBar(title: Text(city.name)),
      body: Stack(
        children: [
          const BackgroundDecorations(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CityHeroImage(
                    city: city,
                    height: 250,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: city.color.withValues(alpha: 0.14),
                          blurRadius: 26,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                city.name,
                                style: theme.textTheme.headlineMedium,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: city.color.withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(city.icon, color: city.color),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            // Metadatos principales en chips visuales.
                            _MetaChip(
                              icon: Icons.public_rounded,
                              text: city.country,
                              color: city.color,
                            ),
                            _MetaChip(
                              icon: Icons.groups_rounded,
                              text: city.populationLabel,
                              color: city.color,
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Text(
                          city.description,
                          style: theme.textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 18),
                        _DialogInfoPanel(username: username, color: city.color),
                        const SizedBox(height: 22),
                        Text(
                          'Puntos destacados',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 12),
                        for (final point in city.highlights) ...[
                          // Lista dinamica de puntos destacados.
                          _HighlightTile(point: point, color: city.color),
                          const SizedBox(height: 10),
                        ],
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () => Navigator.of(context).pop(city.id),
                            icon: const Icon(Icons.delete_outline_rounded),
                            label: const Text('Eliminar ciudad'),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFB91C1C),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DialogInfoPanel extends StatelessWidget {
  const _DialogInfoPanel({required this.username, required this.color});

  final String username;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.chat_bubble_outline_rounded, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Dialogo de ejemplo', style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(
                  'Sesion iniciada para $username.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF475569),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    // Chip reutilizable para mostrar metadata corta.
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(color: color, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _HighlightTile extends StatelessWidget {
  const _HighlightTile({required this.point, required this.color});

  final String point;
  final Color color;

  @override
  Widget build(BuildContext context) {
    // Elemento visual para cada highlight de la ciudad.
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_rounded, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              point,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
