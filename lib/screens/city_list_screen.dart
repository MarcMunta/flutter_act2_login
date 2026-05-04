import 'package:flutter/material.dart';

import '../data/city_data.dart';
import '../theme/app_colors.dart';
import '../widgets/background_decorations.dart';
import '../widgets/city_card.dart';
import 'city_detail_screen.dart';

class CityListScreen extends StatefulWidget {
  const CityListScreen({super.key, required this.username});

  // Valor recibido desde el login para personalizar saludo.
  final String username;

  @override
  State<CityListScreen> createState() => _CityListScreenState();
}

class _CityListScreenState extends State<CityListScreen> {
  final Set<String> _hiddenCityIds = <String>{};

  Future<void> _openCity(BuildContext context, String cityId) async {
    // Navega al detalle usando el id de la ciudad seleccionada.
    final deletedCityId = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) =>
            CityDetailScreen(cityId: cityId, username: widget.username),
      ),
    );

    if (!context.mounted || deletedCityId == null) return;

    setState(() {
      _hiddenCityIds.add(deletedCityId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visibleCities = CityData.cities
        .where((city) => !_hiddenCityIds.contains(city.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Hola, ${widget.username}'),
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
                if (visibleCities.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        'No quedan ciudades visibles. Reinicia la app para verlas de nuevo.',
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  ),
                for (final city in visibleCities) ...[
                  // Renderiza una card por ciudad visible en esta sesion.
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
