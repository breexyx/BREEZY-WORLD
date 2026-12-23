import 'package:flutter/material.dart';
import '../models/edit_item.dart';
import '../theme/breezy_colors.dart';
import '../widgets/breezy_card_thumb.dart';
import '../widgets/glass_panel.dart';
import '../widgets/logo_showcase.dart';
import '../widgets/video_detail_sheet.dart';

class BreezyHomeScreen extends StatelessWidget {
  final List<EditItem> featuredEdits;
  final VoidCallback onEnterWorld;
  final VoidCallback onOpenClocks;

  const BreezyHomeScreen({
    super.key,
    required this.featuredEdits,
    required this.onEnterWorld,
    required this.onOpenClocks,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        const LogoShowcase(),
        const SizedBox(height: 24),
        const Text(
          'Stage 2 Functional Preview · Open Universe',
          style: TextStyle(color: BreezyColors.cyan, fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Text(
          'Enter a Living Street-Art Dimension',
          style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28, height: 1.12),
        ),
        const SizedBox(height: 12),
        Text(
          'Colorful futuristic street art, cyberpunk neon, luxury graffiti, and glitch aesthetics—open to every visitor with no forced registration.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, height: 1.55),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: onEnterWorld,
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: const Text('Enter World', style: TextStyle(fontWeight: FontWeight.w700)),
                style: FilledButton.styleFrom(
                  backgroundColor: BreezyColors.magenta,
                  foregroundColor: BreezyColors.ink,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: onOpenClocks,
              style: OutlinedButton.styleFrom(
                foregroundColor: BreezyColors.ink,
                side: const BorderSide(color: BreezyColors.hairline),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Clocks'),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Featured Edits',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20),
            ),
            TextButton(
              onPressed: onEnterWorld,
              child: const Text('View all', style: TextStyle(color: BreezyColors.cyan)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        for (final item in featuredEdits) ...[
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => showVideoDetailSheet(context, item),
            child: GlassPanel(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BreezyCardThumb(
                    category: item.category,
                    assetPath: item.thumbnailAsset,
                    height: 164,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item.category} · ${item.duration}',
                          style: const TextStyle(color: BreezyColors.muted, fontSize: 12),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.title,
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 17),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.creator,
                          style: const TextStyle(color: BreezyColors.muted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}
