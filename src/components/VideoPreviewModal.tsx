import { useEffect } from 'react';
import { X } from 'lucide-react';
import type { VideoEdit } from '../types';

interface VideoPreviewModalProps {
  edit: VideoEdit | null;
  onClose: () => void;
}

export function VideoPreviewModal({ edit, onClose }: VideoPreviewModalProps) {
  useEffect(() => {
    if (!edit) return;
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, [edit, onClose]);

  if (!edit) return null;

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-labelledby="preview-modal-title"
      className="fixed inset-0 z-50 flex items-center justify-center bg-[#0d0919]/82 p-4 backdrop-blur-lg"
      onClick={onClose}
    >
      <div
        className="glass-panel relative w-full max-w-4xl overflow-hidden rounded-2xl shadow-2xl"
        onClick={(e) => e.stopPropagation()}
      >
        <button
          type="button"
          onClick={onClose}
          aria-label="Close video preview"
          className="absolute right-4 top-4 z-10 flex h-10 w-10 items-center justify-center rounded-full bg-[#161224]/78 text-[#F7F5FF] backdrop-blur-md transition-colors hover:bg-[#E83E9E]"
        >
          <X className="h-5 w-5" />
        </button>

        <div className="relative aspect-video w-full bg-[#120e1f]">
          {edit.videoObjectUrl ? (
            <video
              src={edit.videoObjectUrl}
              controls
              playsInline
              className="h-full w-full object-contain"
            />
          ) : (
            <>
              <img
                src={edit.thumbnail}
                alt={edit.title}
                referrerPolicy="no-referrer"
                className="h-full w-full object-cover"
              />
              <div
                aria-hidden="true"
                className="absolute inset-0 bg-gradient-to-t from-[#161224]/88 via-transparent to-transparent"
              />
              <p className="absolute bottom-4 left-5 right-5 text-xs text-[#CFC8E8]">
                Visual preview frame · Real cloud video streaming connects with Firebase Storage in Stage 3.
              </p>
            </>
          )}
        </div>

        <div className="space-y-3 p-6">
          <p className="text-xs text-[#B8B0D4]">
            {edit.category}
            <span aria-hidden="true"> · </span>
            <span className="font-mono tabular-nums">{edit.duration}</span>
            <span aria-hidden="true"> · </span>
            <span className="font-mono tabular-nums">{edit.year}</span>
            <span aria-hidden="true"> · </span>
            {edit.creatorName} ({edit.creatorHandle})
          </p>
          <h2 id="preview-modal-title" className="font-display text-2xl font-bold text-[#F7F5FF]">
            {edit.title}
          </h2>
          <p className="max-w-3xl text-sm leading-relaxed text-[#CFC8E8]">
            {edit.description}
          </p>
        </div>
      </div>
    </div>
  );
}
