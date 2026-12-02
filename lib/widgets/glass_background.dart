import 'package:flutter/material.dart';

class GlassBackground extends StatelessWidget {
  final Widget child;
  const GlassBackground({super.key, required this.child});

  Widget _blob(double size, Color color) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE0E7FF), Color(0xFFF5F3FF), Color(0xFFDBEAFE)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
              top: -60,
              left: -50,
              child: _blob(220, const Color(0xFF818CF8).withValues(alpha: 0.55))),
          Positioned(
              top: 260,
              right: -80,
              child: _blob(240, const Color(0xFFC084FC).withValues(alpha: 0.40))),
          Positioned(
              bottom: -70,
              left: -30,
              child: _blob(230, const Color(0xFF38BDF8).withValues(alpha: 0.45))),
          child,
        ],
      ),
    );
  }
}