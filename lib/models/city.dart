import 'package:flutter/material.dart';

class City {
  const City({
    required this.id,
    required this.name,
    required this.country,
    required this.populationLabel,
    required this.summary,
    required this.description,
    required this.highlights,
    required this.assetPath,
    required this.color,
    required this.icon,
  });

  final String id; // Clave unica para buscar la ciudad y usar Hero tag.
  final String name; // Nombre visible de la ciudad.
  final String country; // Pais mostrado en lista y detalle.
  final String populationLabel; // Texto formateado para poblacion.
  final String summary; // Resumen corto para la tarjeta.
  final String description; // Descripcion larga para la pantalla detalle.
  final List<String> highlights; // Lista de puntos destacados.
  final String assetPath; // Ruta de imagen local en assets.
  final Color color; // Color tematico por ciudad.
  final IconData icon; // Icono asociado a la ciudad.
}
