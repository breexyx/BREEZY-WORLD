import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../theme/breezy_colors.dart';
import '../widgets/glass_panel.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        const Text(
          'Creative Identity · Artistic Universe',
          style: TextStyle(color: BreezyColors.magenta, fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Text(
          'About BREEZY WORLD',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 26),
        ),
        const SizedBox(height: 10),
        const Text(
          'Designed to feel like stepping into an illuminated digital exhibition rather than a generic social feed. Your original logo stays untouched at the heart of the experience.',
          style: TextStyle(color: BreezyColors.muted, fontSize: 14, height: 1.55),
        ),
        const SizedBox(height: 20),
        for (final pillar in creativePillars) ...[
          GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${pillar.index}. Style Direction',
                  style: TextStyle(
                    color: Color(pillar.colorValue),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  pillar.title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 17),
                ),
                const SizedBox(height: 6),
                Text(
                  pillar.description,
                  style: const TextStyle(color: BreezyColors.muted, fontSize: 13, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 12),
        Text(
          'Development Roadmap',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20),
        ),
        const SizedBox(height: 10),
        GlassPanel(
          child: Column(
            children: [
              for (int i = 0; i < roadmapStages.length; i++) ...[
                if (i > 0) const Divider(color: BreezyColors.hairline, height: 22),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            roadmapStages[i]['stage']!,
                            style: const TextStyle(color: BreezyColors.cyan, fontSize: 11, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            roadmapStages[i]['title']!,
                            style: const TextStyle(color: BreezyColors.ink, fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      roadmapStages[i]['status']!,
                      style: const TextStyle(color: BreezyColors.muted, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
