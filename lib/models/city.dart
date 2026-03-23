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

  final String id;
  final String name;
  final String country;
  final String populationLabel;
  final String summary;
  final String description;
  final List<String> highlights;
  final String assetPath;
  final Color color;
  final IconData icon;
}
