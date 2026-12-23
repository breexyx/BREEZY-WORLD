import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/edit_item.dart';
import '../theme/breezy_colors.dart';
import '../widgets/breezy_card_thumb.dart';
import '../widgets/glass_panel.dart';
import '../widgets/video_detail_sheet.dart';

class EditsScreen extends StatelessWidget {
  final List<EditItem> edits;
  final String selectedCategory;
  final ValueChanged<String> onCategoryChanged;

  const EditsScreen({
    super.key,
    required this.edits,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'Edits Gallery',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 26),
        ),
        const SizedBox(height: 6),
        const Text(
          'Browse and preview approved visual edits without creating an account.',
          style: TextStyle(color: BreezyColors.muted, fontSize: 14, height: 1.45),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: editCategories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final cat = editCategories[i];
              final active = cat == selectedCategory;
              return ChoiceChip(
                label: Text(cat),
                selected: active,
                onSelected: (_) => onCategoryChanged(cat),
                selectedColor: BreezyColors.magenta,
                backgroundColor: BreezyColors.surface,
                side: BorderSide(color: active ? BreezyColors.magenta : BreezyColors.hairline),
                labelStyle: TextStyle(
                  color: active ? BreezyColors.ink : BreezyColors.muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        if (edits.isEmpty)
          GlassPanel(
            child: Column(
              children: [
                const Icon(Icons.movie_filter_outlined, size: 32, color: BreezyColors.cyan),
                const SizedBox(height: 10),
                Text(
                  'No edits in $selectedCategory yet',
                  style: const TextStyle(color: BreezyColors.ink, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Switch categories or submit a local preview edit.',
                  style: TextStyle(color: BreezyColors.muted, fontSize: 13),
                ),
              ],
            ),
          )
        else
          for (final item in edits) ...[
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
                      height: 180,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${item.category} · ${item.duration} · ${item.year}',
                            style: const TextStyle(color: BreezyColors.muted, fontSize: 12),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.title,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: BreezyColors.muted, fontSize: 13, height: 1.45),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${item.creator} · ${item.creatorHandle}',
                            style: const TextStyle(color: BreezyColors.cyan, fontSize: 12),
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
