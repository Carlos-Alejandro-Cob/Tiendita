import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Widget que crea un efecto portal animado de fondo
class PortalEffect extends StatefulWidget {
  final Widget child;
  final double width;
  final double height;

  const PortalEffect({
    super.key,
    required this.child,
    required this.width,
    required this.height,
  });

  @override
  State<PortalEffect> createState() => _PortalEffectState();
}

class _PortalEffectState extends State<PortalEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return SizedBox(
          width: widget.width,
          height: widget.height,
          child: Stack(
            children: [
              // Contenido primero (imagen del dueño)
              widget.child,
              // Efecto portal como filtro/overlay encima
              CustomPaint(
                size: Size(widget.width, widget.height),
                painter: PortalPainter(
                  animationValue: _controller.value,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class PortalPainter extends CustomPainter {
  final double animationValue;

  PortalPainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    // Crear múltiples círculos concéntricos con gradientes animados
    for (int i = 0; i < 5; i++) {
      final progress = (animationValue + i * 0.2) % 1.0;
      final currentRadius = radius * (0.3 + i * 0.15);
      
      // Colores del portal (púrpura, azul, magenta) - más visibles
      final color1 = Color.lerp(
        const Color(0xFF6A0DAD), // Púrpura oscuro
        const Color(0xFF4B0082), // Índigo
        progress,
      )!;
      
      final color2 = Color.lerp(
        const Color(0xFF8B00FF), // Violeta
        const Color(0xFF6A0DAD), // Púrpura oscuro
        progress,
      )!;
      
      final color3 = Color.lerp(
        const Color(0xFF9370DB), // Púrpura medio
        const Color(0xFF8B00FF), // Violeta
        progress,
      )!;

      // Crear gradiente radial con opacidad ajustada para efecto filtro
      final gradient = RadialGradient(
        colors: [
          color1.withValues(alpha: 0.2),
          color2.withValues(alpha: 0.35),
          color3.withValues(alpha: 0.5),
          color2.withValues(alpha: 0.35),
          color1.withValues(alpha: 0.2),
        ],
        stops: const [0.0, 0.3, 0.5, 0.7, 1.0],
      );

      final paint = Paint()
        ..shader = gradient.createShader(
          Rect.fromCircle(center: center, radius: currentRadius),
        )
        ..style = PaintingStyle.fill
        ..blendMode = BlendMode.overlay; // Modo de mezcla para efecto filtro

      // Dibujar círculo con rotación
      final angle = progress * 2 * math.pi;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      canvas.translate(-center.dx, -center.dy);
      
      canvas.drawCircle(center, currentRadius, paint);
      canvas.restore();
    }

    // Agregar partículas brillantes
    for (int i = 0; i < 8; i++) {
      final particleAngle = (animationValue * 2 * math.pi) + (i * math.pi / 4);
      final particleDistance = radius * 0.7;
      final particleX = center.dx + math.cos(particleAngle) * particleDistance;
      final particleY = center.dy + math.sin(particleAngle) * particleDistance;
      
      final particlePaint = Paint()
        ..color = const Color(0xFFFF00FF).withValues(alpha: 0.6)
        ..style = PaintingStyle.fill
        ..blendMode = BlendMode.screen; // Modo de mezcla para partículas brillantes
      
      canvas.drawCircle(
        Offset(particleX, particleY),
        4.0,
        particlePaint,
      );
    }

    // Efecto de brillo central más visible
    final shimmerGradient = RadialGradient(
      colors: [
        Colors.white.withValues(alpha: 0.0),
        Colors.white.withValues(alpha: 0.2),
        Colors.white.withValues(alpha: 0.0),
      ],
    );
    
    final shimmerPaint = Paint()
      ..shader = shimmerGradient.createShader(
        Rect.fromCircle(center: center, radius: radius * 0.4),
      )
      ..blendMode = BlendMode.softLight; // Modo de mezcla suave para el brillo
    
    canvas.drawCircle(center, radius * 0.4, shimmerPaint);
    
    // Borde del portal sutil como filtro
    final borderPaint = Paint()
      ..color = const Color(0xFF8B00FF).withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..blendMode = BlendMode.overlay;
    
    canvas.drawCircle(center, radius * 0.9, borderPaint);
  }

  @override
  bool shouldRepaint(PortalPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}

