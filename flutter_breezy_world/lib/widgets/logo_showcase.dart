import 'package:flutter/material.dart';
import '../theme/breezy_colors.dart';

/// Displays the original BREEZY WORLD logo asset untouched.
/// Adds an animated light sweep around the frame without modifying the artwork.
class LogoShowcase extends StatefulWidget {
  final String? assetPath;
  const LogoShowcase({super.key, this.assetPath});

  @override
  State<LogoShowcase> createState() => _LogoShowcaseState();
}

class _LogoShowcaseState extends State<LogoShowcase>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sweep;

  @override
  void initState() {
    super.initState();
    _sweep = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4800),
    )..repeat();
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        color: BreezyColors.surfaceElevated.withOpacity(0.75),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: BreezyColors.hairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (widget.assetPath != null)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Image.asset(
                widget.assetPath!,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            )
          else
            Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.image_outlined, size: 32, color: BreezyColors.cyan),
                SizedBox(height: 8),
                Text(
                  'Place original logo in assets/logo/',
                  style: TextStyle(color: BreezyColors.muted, fontSize: 13),
                ),
              ],
            ),
          AnimatedBuilder(
            animation: _sweep,
            builder: (_, __) {
              final dx = -1.6 + (_sweep.value * 3.2);
              return FractionalTranslation(
                translation: Offset(dx, 0),
                child: Transform.rotate(
                  angle: -0.35,
                  child: Container(
                    width: 84,
                    height: 300,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.white.withOpacity(0.18),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
