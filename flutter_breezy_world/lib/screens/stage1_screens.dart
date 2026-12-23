import 'package:flutter/material.dart';
import '../theme/breezy_colors.dart';
import '../widgets/glass_panel.dart';
import '../widgets/logo_showcase.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onEnterWorld;
  const HomeScreen({super.key, required this.onEnterWorld});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 16),
        const LogoShowcase(),
        const SizedBox(height: 28),
        Text(
          'BREEZY WORLD',
          style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32),
        ),
        const SizedBox(height: 12),
        Text(
          'Stage 1 foundation is active. Street art, neon light, luxury graffiti, and experimental motion live here.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15, height: 1.55),
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: onEnterWorld,
          style: FilledButton.styleFrom(
            backgroundColor: BreezyColors.magenta,
            foregroundColor: BreezyColors.ink,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: const Text('Enter World', style: TextStyle(fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }
}

class StagePlaceholderScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const StagePlaceholderScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: GlassPanel(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 36, color: BreezyColors.cyan),
              const SizedBox(height: 14),
              Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 24)),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
