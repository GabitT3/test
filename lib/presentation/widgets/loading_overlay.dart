import 'package:flutter/material.dart';
import 'dart:math' show cos, sin;

class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final String message;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message = 'Veuillez patienter',
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: const Color(0xFF8C1D6B).withOpacity(0.1),
            child: Center(
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  width: 200,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 50,
                        height: 50,
                        child: CircularProgressIndicator(
                         
                          valueColor: AlwaysStoppedAnimation<Color>(
                            const Color(0xFF8C1D6B),
                          ),
                          
                          backgroundColor: const Color(
                            0xFF8C1D6B,
                          ).withOpacity(0.2),
                          strokeWidth: 5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF1F2937),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}


class LoadingDotsOverlay extends StatefulWidget {
  final bool isLoading;
  final Widget child;
  final String message;

  const LoadingDotsOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message = 'Veuillez patienter',
  });

  @override
  State<LoadingDotsOverlay> createState() => _LoadingDotsOverlayState();
}

class _LoadingDotsOverlayState extends State<LoadingDotsOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.isLoading)
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Animation de points en cercle
                  SizedBox(
                    width: 80,
                    height: 80,
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return CustomPaint(
                          painter: DotsPainter(
                            progress: _controller.value,
                            dotsColor: const Color(0xFF8C1D6B),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Message de chargement
                  Text(
                    widget.message,
                    style: const TextStyle(
                      color: Color(0xFF1F2937),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class DotsPainter extends CustomPainter {
  final double progress;
  final Color dotsColor;
  final int dotsCount;

  DotsPainter({
    required this.progress,
    required this.dotsColor,
    this.dotsCount = 8,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    for (int i = 0; i < dotsCount; i++) {
      final angle = 2 * 3.14159 * (i / dotsCount);
      final position =
          center + Offset(radius * cos(angle), radius * sin(angle));

      // Calculer l'opacité de chaque point en fonction de sa position et du progrès
      final dotProgress = (i / dotsCount - progress) % 1.0;
      final opacity = (1.0 - dotProgress) % 1.0;

      canvas.drawCircle(
        position,
        5.0,
        Paint()
          ..color = dotsColor.withOpacity(opacity)
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant DotsPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
