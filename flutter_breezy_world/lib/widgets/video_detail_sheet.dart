import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/edit_item.dart';
import '../theme/breezy_colors.dart';
import 'breezy_card_thumb.dart';

Future<void> showVideoDetailSheet(BuildContext context, EditItem item) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: BreezyColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => _VideoDetailBody(item: item),
  );
}

class _VideoDetailBody extends StatefulWidget {
  final EditItem item;
  const _VideoDetailBody({required this.item});

  @override
  State<_VideoDetailBody> createState() => _VideoDetailBodyState();
}

class _VideoDetailBodyState extends State<_VideoDetailBody> {
  VideoPlayerController? _controller;
  bool _isReady = false;
  String? _videoError;

  @override
  void initState() {
    super.initState();
    final path = widget.item.localVideoPath;
    if (path != null && path.isNotEmpty) {
      _initVideo(path);
    }
  }

  Future<void> _initVideo(String path) async {
    try {
      final ctrl = VideoPlayerController.file(File(path));
      _controller = ctrl;
      await ctrl.initialize();
      if (!mounted) {
        await ctrl.dispose();
        return;
      }
      ctrl.addListener(() {
        if (mounted) setState(() {});
      });
      setState(() => _isReady = true);
    } catch (_) {
      if (mounted) {
        setState(() {
          _videoError = 'Could not load this local video file on the current device.';
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = _controller;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: _isReady && ctrl != null
                  ? Column(
                      children: [
                        AspectRatio(
                          aspectRatio: ctrl.value.aspectRatio,
                          child: VideoPlayer(ctrl),
                        ),
                        Container(
                          color: BreezyColors.background,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () => ctrl.value.isPlaying
                                    ? ctrl.pause()
                                    : ctrl.play(),
                                icon: Icon(
                                  ctrl.value.isPlaying
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                  color: BreezyColors.cyan,
                                ),
                              ),
                              Expanded(
                                child: VideoProgressIndicator(
                                  ctrl,
                                  allowScrubbing: true,
                                  colors: const VideoProgressColors(
                                    playedColor: BreezyColors.magenta,
                                    bufferedColor: Colors.white24,
                                    backgroundColor: Colors.white12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${_fmt(ctrl.value.position)} / ${_fmt(ctrl.value.duration)}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: BreezyColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        BreezyCardThumb(
                          category: widget.item.category,
                          assetPath: widget.item.thumbnailAsset,
                          height: 210,
                          showPlayIcon: false,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Text(
                            _videoError ??
                                'Sample preview entry · Cloud video streaming connects with Firebase Storage in Stage 3.',
                            style: const TextStyle(
                              fontSize: 12,
                              color: BreezyColors.ink,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
            const SizedBox(height: 18),
            Text(
              '${widget.item.category} · ${widget.item.duration} · ${widget.item.year}',
              style: const TextStyle(color: BreezyColors.cyan, fontSize: 12),
            ),
            const SizedBox(height: 6),
            Text(
              widget.item.title,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 6),
            Text(
              '${widget.item.creator} · ${widget.item.creatorHandle}',
              style: const TextStyle(color: BreezyColors.muted, fontSize: 13),
            ),
            const SizedBox(height: 12),
            Text(
              widget.item.description,
              style: const TextStyle(
                color: BreezyColors.ink,
                fontSize: 14,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              style: FilledButton.styleFrom(
                backgroundColor: BreezyColors.surfaceElevated,
                foregroundColor: BreezyColors.ink,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Close Preview'),
            ),
          ],
        ),
      ),
    );
  }
}
