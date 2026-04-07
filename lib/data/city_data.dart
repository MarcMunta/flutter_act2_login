import 'package:flutter/material.dart';

import '../models/city.dart';

class CityData {
  CityData._();

  // Catalogo local de ciudades mostrado en lista y detalle.
  static const cities = <City>[
    City(
      id: 'delhi',
      name: 'Delhi',
      country: 'India',
      populationLabel: 'Poblacion aprox. 16,8 M',
      summary:
          'Capital con historia imperial, grandes bazares y monumentos como el Fuerte Rojo.',
      description:
          'Delhi combina barrios historicos, grandes avenidas y una vida urbana muy intensa. '
          'En la zona antigua destacan Jama Masjid, Chandni Chowk y el Fuerte Rojo, '
          'mientras que Nueva Delhi concentra instituciones, jardines y avenidas monumentales.',
      highlights: [
        'Fuerte Rojo y Jama Masjid',
        'Mercados tradicionales en Chandni Chowk',
        'Contraste entre ciudad historica y moderna',
      ],
      assetPath: 'assets/images/delhi.jpg',
      color: Color(0xFFD97706),
      icon: Icons.temple_hindu_rounded,
    ),
    City(
      id: 'london',
      name: 'London',
      country: 'Reino Unido',
      populationLabel: 'Poblacion aprox. 9,1 M',
      summary:
          'Una capital cosmopolita atravesada por el Tamesis, museos y barrios con mucha identidad.',
      description:
          'London mezcla patrimonio historico y vida contemporanea. Westminster, la City, '
          'Camden o Notting Hill muestran ambientes muy diferentes dentro de una misma metropoli. '
          'Es una ciudad muy conectada, multicultural y con una oferta cultural enorme.',
      highlights: [
        'Big Ben, Westminster y el rio Tamesis',
        'Museos y teatros de referencia',
        'Barrios con estilos muy distintos',
      ],
      assetPath: 'assets/images/london.jpg',
      color: Color(0xFF2563EB),
      icon: Icons.account_balance_rounded,
    ),
    City(
      id: 'vancouver',
      name: 'Vancouver',
      country: 'Canada',
      populationLabel: 'Poblacion aprox. 662 mil',
      summary:
          'Ciudad costera rodeada de montanas, muy ligada al deporte, la naturaleza y el Pacifico.',
      description:
          'Vancouver destaca por su equilibrio entre paisaje natural y entorno urbano. '
          'Stanley Park, el puerto y sus vistas a las montanas hacen que sea una ciudad muy atractiva '
          'para quienes buscan calidad de vida y actividades al aire libre.',
      highlights: [
        'Montanas, mar y skyline en la misma vista',
        'Stanley Park como gran pulmon urbano',
        'Ambiente activo y muy orientado al exterior',
      ],
      assetPath: 'assets/images/vancouver.jpg',
      color: Color(0xFF0F766E),
      icon: Icons.forest_rounded,
    ),
    City(
      id: 'new-york',
      name: 'New York',
      country: 'Estados Unidos',
      populationLabel: 'Poblacion aprox. 8,8 M',
      summary:
          'Centro global de negocios, cultura y ocio, formado por cinco distritos con mucha personalidad.',
      description:
          'New York es una ciudad iconica por su energia y su capacidad para concentrar tendencias, '
          'negocios y vida cultural. Manhattan, Brooklyn, Queens, el Bronx y Staten Island forman una '
          'metropoli muy diversa, con rascacielos, parques y barrios reconocibles en todo el mundo.',
      highlights: [
        'Skyline de Manhattan y Central Park',
        'Broadway, museos y vida cultural continua',
        'Cinco distritos con identidades propias',
      ],
      assetPath: 'assets/images/new_york.jpg',
      color: Color(0xFFB45309),
      icon: Icons.location_city_rounded,
    ),
  ];

  static City byId(String id) {
    // Recupera una ciudad por id para la pantalla de detalle.
    return cities.firstWhere((city) => city.id == id);
  }
}
