import 'package:flutter/material.dart';
import '../models/edit_item.dart';
import '../state/breezy_controller.dart';
import '../theme/breezy_colors.dart';
import '../widgets/glass_panel.dart';
import '../widgets/video_detail_sheet.dart';

class AdminScreen extends StatelessWidget {
  final BreezyController controller;
  const AdminScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        final profile = controller.profile;
        final edits = controller.allEdits;

        return Scaffold(
          backgroundColor: BreezyColors.background,
          appBar: AppBar(
            backgroundColor: BreezyColors.surface,
            title: const Text('Admin Dashboard Preview'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              GlassPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Protected Moderation Preview',
                      style: TextStyle(color: BreezyColors.orange, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Stage 2 local UI preview only. Real server-enforced administrator permissions require Firebase Auth & Firestore Security Rules in Stages 3–4.',
                      style: TextStyle(color: BreezyColors.muted, fontSize: 13, height: 1.45),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: controller.toggleAdminPreview,
                      icon: Icon(
                        profile.isAdminPreview ? Icons.lock_open : Icons.lock_outline,
                        size: 18,
                      ),
                      label: Text(
                        profile.isAdminPreview
                            ? 'Lock Preview Controls'
                            : 'Unlock Admin Preview',
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: BreezyColors.orange,
                        foregroundColor: BreezyColors.background,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (profile.isAdminPreview)
                for (final item in edits) ...[
                  GlassPanel(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            color: BreezyColors.ink,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.creator} · ${item.category} · ${item.status.name.toUpperCase()}',
                          style: const TextStyle(color: BreezyColors.cyan, fontSize: 12),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            OutlinedButton(
                              onPressed: () => showVideoDetailSheet(context, item),
                              child: const Text('Preview'),
                            ),
                            FilledButton(
                              onPressed: () => controller.moderateEdit(
                                item.id,
                                SubmissionStatus.approved,
                              ),
                              style: FilledButton.styleFrom(
                                backgroundColor: BreezyColors.cyan,
                                foregroundColor: BreezyColors.background,
                              ),
                              child: const Text('Approve'),
                            ),
                            OutlinedButton(
                              onPressed: () => controller.moderateEdit(
                                item.id,
                                SubmissionStatus.rejected,
                              ),
                              child: const Text(
                                'Reject',
                                style: TextStyle(color: BreezyColors.orange),
                              ),
                            ),
                            TextButton(
                              onPressed: () => controller.deleteEdit(item.id),
                              child: const Text(
                                'Remove',
                                style: TextStyle(color: BreezyColors.orange),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
            ],
          ),
        );
      },
    );
  }
}
