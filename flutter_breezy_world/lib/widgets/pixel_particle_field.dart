import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/breezy_colors.dart';

class PixelParticleField extends StatefulWidget {
  final int count;
  const PixelParticleField({super.key, this.count = 24});

  @override
  State<PixelParticleField> createState() => _PixelParticleFieldState();
}

class _PixelParticleFieldState extends State<PixelParticleField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_PixelMote> _motes;

  @override
  void initState() {
    super.initState();
    final rng = Random(42);
    const palette = [
      BreezyColors.violet,
      BreezyColors.magenta,
      BreezyColors.cyan,
      BreezyColors.orange,
    ];
    _motes = List.generate(widget.count, (i) {
      return _PixelMote(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        size: 3.0 + rng.nextDouble() * 4.0,
        speed: 0.018 + rng.nextDouble() * 0.032,
        color: palette[i % palette.length].withOpacity(0.45),
      );
    });
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) => CustomPaint(
          painter: _PixelFieldPainter(_motes, _controller.value),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _PixelMote {
  final double x;
  final double y;
  final double size;
  final double speed;
  final Color color;
  _PixelMote({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.color,
  });
}

class _PixelFieldPainter extends CustomPainter {
  final List<_PixelMote> motes;
  final double progress;
  _PixelFieldPainter(this.motes, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (final m in motes) {
      final dy = (m.y - progress * m.speed * 18) % 1.0;
      paint.color = m.color;
      canvas.drawRect(
        Rect.fromLTWH(m.x * size.width, dy * size.height, m.size, m.size),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PixelFieldPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
