import 'package:flutter/material.dart';
import '../theme/breezy_colors.dart';

class BreezyCardThumb extends StatelessWidget {
  final String category;
  final String? assetPath;
  final double height;
  final bool showPlayIcon;

  const BreezyCardThumb({
    super.key,
    required this.category,
    this.assetPath,
    this.height = 172,
    this.showPlayIcon = true,
  });

  List<Color> _paletteFor(String cat) {
    switch (cat) {
      case 'Cyberpunk':
        return const [Color(0xFF1B2B5C), Color(0xFF6B21A8), Color(0xFF0E7490)];
      case 'Graffiti':
        return const [Color(0xFF4A1D5E), Color(0xFFBE185D), Color(0xFFEA580C)];
      case 'Glitch Art':
        return const [Color(0xFF1E1B4B), Color(0xFF7C3AED), Color(0xFF06B6D4)];
      default:
        return const [Color(0xFF2E1065), Color(0xFF9333EA), Color(0xFFF97316)];
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = _paletteFor(category);

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (assetPath != null)
              Image.asset(
                assetPath!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _gradientBackdrop(colors),
              )
            else
              _gradientBackdrop(colors),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    BreezyColors.background.withOpacity(0.76),
                  ],
                ),
              ),
            ),
            if (showPlayIcon)
              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: BreezyColors.background.withOpacity(0.78),
                    shape: BoxShape.circle,
                    border: Border.all(color: BreezyColors.hairline),
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: BreezyColors.ink,
                    size: 24,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _gradientBackdrop(List<Color> colors) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: CustomPaint(painter: _SubtlePixelBlocksPainter()),
    );
  }
}

class _SubtlePixelBlocksPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white.withOpacity(0.08);
    for (int i = 0; i < 6; i++) {
      final dx = size.width * (0.12 + i * 0.14);
      final dy = size.height * (i.isEven ? 0.22 : 0.48);
      canvas.drawRect(Rect.fromLTWH(dx, dy, 16, 16), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
