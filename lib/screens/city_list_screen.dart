import 'package:flutter/material.dart';

import '../data/city_data.dart';
import '../theme/app_colors.dart';
import '../widgets/background_decorations.dart';
import '../widgets/city_card.dart';
import 'city_detail_screen.dart';

class CityListScreen extends StatelessWidget {
  const CityListScreen({super.key, required this.username});

  final String username; // Valor recibido desde el login para personalizar saludo.

  Future<void> _showDialogExample(BuildContext context) {
    // Ejemplo de showDialog con acciones, como en la actividad.
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Dialogo de ejemplo'),
        content: Text('Sesion iniciada para $username.'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'Cancelar'),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'OK'),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _openCity(BuildContext context, String cityId) {
    // Navega al detalle usando el id de la ciudad seleccionada.
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => CityDetailScreen(cityId: cityId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Hola, $username'),
        actions: [
          IconButton(
            onPressed: () => _showDialogExample(context),
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            tooltip: 'Mostrar dialogo',
          ),
        ],
      ), // Confirma sesion iniciada.
      body: Stack(
        children: [
          const BackgroundDecorations(invert: true),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.secondary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.18),
                        blurRadius: 28,
                        offset: const Offset(0, 16),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ciudades destacadas',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Selecciona una ciudad para abrir su ficha en detalle. '
                        'La transicion usa Hero y la informacion se carga por identificador.',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                for (final city in CityData.cities) ...[ // Renderiza una card por ciudad del catalogo.
                  CityCard(
                    city: city,
                    onTap: () => _openCity(context, city.id),
                  ),
                  const SizedBox(height: 14),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
