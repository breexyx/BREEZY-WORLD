import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/breezy_colors.dart';

class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: BreezyColors.surface.withOpacity(0.74),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: BreezyColors.hairline),
          ),
          child: child,
        ),
      ),
    );
  }
}
