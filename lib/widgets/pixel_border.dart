import 'package:flutter/material.dart';

/// Widget que crea un borde estilo pixel art con textura
class PixelBorder extends StatelessWidget {
  final Widget child;
  final Color borderColor;
  final Color backgroundColor;
  final double borderWidth;
  final EdgeInsets? padding;

  const PixelBorder({
    super.key,
    required this.child,
    this.borderColor = const Color(0xFF8B6914), // Dorado oscuro
    this.backgroundColor = const Color(0xFF1A1A1A), // Negro oscuro
    this.borderWidth = 2.0,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(
          color: borderColor,
          width: borderWidth,
        ),
        // Efecto de textura con sombra interna
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 0,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// Widget para crear un borde más elaborado estilo marco de madera
class OrnateBorder extends StatelessWidget {
  final Widget child;
  final Color borderColor;
  final Color backgroundColor;

  const OrnateBorder({
    super.key,
    required this.child,
    this.borderColor = const Color(0xFF8B6914),
    this.backgroundColor = const Color(0xFF2A1F0A),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(
          color: borderColor,
          width: 3.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 4,
            offset: const Offset(3, 3),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: borderColor.withValues(alpha: 0.5),
            width: 1.0,
          ),
        ),
        child: child,
      ),
    );
  }
}

