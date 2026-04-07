import 'package:flutter/material.dart';

class BackgroundDecorations extends StatelessWidget {
  const BackgroundDecorations({super.key, this.invert = false});

  final bool invert; // Cambia paleta para variar fondo entre pantallas.

  @override
  Widget build(BuildContext context) {
    // Gradientes suaves que simulan manchas de color de fondo.
    final topColors = invert
        ? const [Color(0xFFBAE6FD), Color(0xFFE0F2FE)]
        : const [Color(0xFF99F6E4), Color(0xFFCCFBF1)];
    final bottomColors = invert
        ? const [Color(0xFFFDE68A), Color(0xFFFEF3C7)]
        : const [Color(0xFFBFDBFE), Color(0xFFDBEAFE)];

    return IgnorePointer(
      // Evita que decoraciones bloqueen toques del usuario.
      child: Stack(
        children: [
          Positioned(
            top: -90,
            right: -50,
            child: _BlurCircle(size: 230, colors: topColors),
          ),
          Positioned(
            bottom: -120,
            left: -70,
            child: _BlurCircle(size: 280, colors: bottomColors),
          ),
          Positioned(
            top: 180,
            left: -40,
            child: _BlurCircle(
              size: 140,
              colors: [
                Colors.white.withValues(alpha: 0.95),
                Colors.white.withValues(alpha: 0.45),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BlurCircle extends StatelessWidget {
  const _BlurCircle({required this.size, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    // Capa circular con gradiente para construir profundidad visual.
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }
}
