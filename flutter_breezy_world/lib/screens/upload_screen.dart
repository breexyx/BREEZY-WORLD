import 'dart:async';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../data/sample_data.dart';
import '../models/edit_item.dart';
import '../state/breezy_controller.dart';
import '../theme/breezy_colors.dart';
import '../widgets/auth_sheet.dart';
import '../widgets/glass_panel.dart';

class UploadScreen extends StatefulWidget {
  final BreezyController controller;
  const UploadScreen({super.key, required this.controller});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String _category = 'Street Motion';
  String? _videoPath;
  String? _videoName;
  VideoPlayerController? _previewCtrl;
  double? _progress;
  String? _message;
  Timer? _timer;

  List<String> get _uploadCategories =>
      editCategories.where((c) => c != 'All').toList();

  @override
  void dispose() {
    _timer?.cancel();
    _previewCtrl?.dispose();
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickVideo() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result == null || result.files.isEmpty) return;
    final path = result.files.single.path;
    if (path == null) return;

    await _previewCtrl?.dispose();
    final ctrl = VideoPlayerController.file(File(path));
    try {
      await ctrl.initialize();
      if (!mounted) {
        await ctrl.dispose();
        return;
      }
      setState(() {
        _videoPath = path;
        _videoName = result.files.single.name;
        _previewCtrl = ctrl;
        _message = null;
      });
    } catch (_) {
      await ctrl.dispose();
      if (mounted) {
        setState(() {
          _videoPath = path;
          _videoName = result.files.single.name;
          _previewCtrl = null;
          _message = 'Selected file saved, but inline preview could not initialize.';
        });
      }
    }
  }

  void _submit() {
    if (_titleCtrl.text.trim().isEmpty) {
      setState(() => _message = 'Enter a title before submitting your edit.');
      return;
    }

    setState(() {
      _progress = 0.08;
      _message = null;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 180), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      final next = (_progress ?? 0) + 0.24;
      if (next >= 1.0) {
        t.cancel();
        widget.controller.submitEdit(
          title: _titleCtrl.text.trim(),
          description: _descCtrl.text.trim(),
          category: _category,
          localVideoPath: _videoPath,
        );
        _previewCtrl?.dispose();
        setState(() {
          _previewCtrl = null;
          _videoPath = null;
          _videoName = null;
          _titleCtrl.clear();
          _descCtrl.clear();
          _progress = null;
          _message = 'Submitted locally as Pending (awaiting Stage 3 cloud storage).';
        });
      } else {
        setState(() => _progress = next);
      }
    });
  }

  Color _statusColor(SubmissionStatus status) {
    switch (status) {
      case SubmissionStatus.approved:
        return BreezyColors.cyan;
      case SubmissionStatus.rejected:
        return BreezyColors.orange;
      case SubmissionStatus.pending:
        return BreezyColors.magenta;
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.controller.profile;
    final submissions = widget.controller.userSubmissions;

    if (!profile.signedIn) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: GlassPanel(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline_rounded, size: 36, color: BreezyColors.cyan),
                const SizedBox(height: 12),
                Text(
                  'Account Required to Upload',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 21),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Visitors can browse Edits, Clocks, and About freely. Sign in with a local preview account to test uploading videos for admin approval.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: BreezyColors.muted, fontSize: 13, height: 1.5),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () => showAuthSheet(context, widget.controller),
                  style: FilledButton.styleFrom(
                    backgroundColor: BreezyColors.magenta,
                    foregroundColor: BreezyColors.ink,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Sign In to Upload', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'Upload Your Edit',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 26),
        ),
        const SizedBox(height: 6),
        const Text(
          'Local Stage 2 submission workflow. Firebase Storage connects in Stage 3.',
          style: TextStyle(color: BreezyColors.muted, fontSize: 13),
        ),
        const SizedBox(height: 18),
        GlassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OutlinedButton.icon(
                onPressed: _pickVideo,
                icon: const Icon(Icons.video_library_outlined, color: BreezyColors.cyan),
                label: Text(_videoName ?? 'Select Video From Device'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: BreezyColors.ink,
                  side: const BorderSide(color: BreezyColors.hairline),
                  padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              if (_previewCtrl != null && _previewCtrl!.value.isInitialized) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AspectRatio(
                    aspectRatio: _previewCtrl!.value.aspectRatio,
                    child: VideoPlayer(_previewCtrl!),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              TextField(
                controller: _titleCtrl,
                decoration: _inputDecoration('Edit title'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _category,
                dropdownColor: BreezyColors.surface,
                decoration: _inputDecoration('Category'),
                items: _uploadCategories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _category = v);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: _inputDecoration('Description'),
              ),
              if (_progress != null) ...[
                const SizedBox(height: 14),
                LinearProgressIndicator(
                  value: _progress,
                  color: BreezyColors.magenta,
                  backgroundColor: Colors.white12,
                  borderRadius: BorderRadius.circular(8),
                ),
              ],
              if (_message != null) ...[
                const SizedBox(height: 12),
                Text(
                  _message!,
                  style: const TextStyle(color: BreezyColors.cyan, fontSize: 12),
                ),
              ],
              const SizedBox(height: 18),
              FilledButton(
                onPressed: _progress == null ? _submit : null,
                style: FilledButton.styleFrom(
                  backgroundColor: BreezyColors.magenta,
                  foregroundColor: BreezyColors.ink,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Submit For Approval', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Your Submission Queue',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 19),
        ),
        const SizedBox(height: 10),
        if (submissions.isEmpty)
          const GlassPanel(
            child: Text(
              'No submissions yet. Send a draft to test Pending, Approved, and Rejected states.',
              style: TextStyle(color: BreezyColors.muted, fontSize: 13),
            ),
          )
        else
          GlassPanel(
            child: Column(
              children: [
                for (int i = 0; i < submissions.length; i++) ...[
                  if (i > 0) const Divider(color: BreezyColors.hairline, height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              submissions[i].title,
                              style: const TextStyle(
                                color: BreezyColors.ink,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${submissions[i].category} · ${submissions[i].createdAt}',
                              style: const TextStyle(color: BreezyColors.muted, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        submissions[i].status.name.toUpperCase(),
                        style: TextStyle(
                          color: _statusColor(submissions[i].status),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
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

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: BreezyColors.background,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BreezyColors.hairline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BreezyColors.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BreezyColors.cyan),
      ),
    );
  }
}
