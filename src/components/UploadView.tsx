import { useEffect, useRef, useState, type ChangeEvent, type FormEvent } from 'react';
import { Lock, UploadCloud } from 'lucide-react';
import { ASSETS, EDIT_CATEGORIES } from '../data/universe';
import type { EditCategory, LocalProfile, VideoEdit } from '../types';

interface UploadViewProps {
  profile: LocalProfile;
  userSubmissions: VideoEdit[];
  onOpenAuth: () => void;
  onAddSubmission: (submission: VideoEdit) => void;
}

const UPLOAD_CATEGORIES = EDIT_CATEGORIES.filter(
  (c): c is Exclude<EditCategory, 'All'> => c !== 'All',
);

export function UploadView({
  profile,
  userSubmissions,
  onOpenAuth,
  onAddSubmission,
}: UploadViewProps) {
  const inputRef = useRef<HTMLInputElement | null>(null);
  const [title, setTitle] = useState('');
  const [description, setDescription] = useState('');
  const [category, setCategory] = useState<Exclude<EditCategory, 'All'>>('Street Motion');
  const [selectedFile, setSelectedFile] = useState<File | null>(null);
  const [previewUrl, setPreviewUrl] = useState<string | null>(null);
  const [progress, setProgress] = useState<number | null>(null);
  const [feedback, setFeedback] = useState('');

  useEffect(() => {
    return () => {
      if (previewUrl) URL.revokeObjectURL(previewUrl);
    };
  }, [previewUrl]);

  const handleFileChange = (e: ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    if (previewUrl) URL.revokeObjectURL(previewUrl);
    setSelectedFile(file);
    setPreviewUrl(URL.createObjectURL(file));
    setFeedback('');
  };

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    if (!title.trim()) {
      setFeedback('Add a title for your edit before submitting.');
      return;
    }
    setFeedback('');
    setProgress(8);

    const timer = window.setInterval(() => {
      setProgress((prev) => {
        if (prev === null) return null;
        if (prev >= 100) {
          window.clearInterval(timer);
          const created: VideoEdit = {
            id: `local-${Date.now()}`,
            title: title.trim(),
            description:
              description.trim() ||
              'Local Stage 1/2 submission preview queued for review.',
            creatorName: profile.displayName,
            creatorHandle: profile.username,
            category,
            duration: '01:00',
            year: String(new Date().getFullYear()),
            thumbnail:
              category === 'Graffiti'
                ? ASSETS.graffitiMural
                : category === 'Glitch Art'
                  ? ASSETS.arcadeTunnel
                  : category === 'Cyberpunk'
                    ? ASSETS.neonDrift
                    : ASSETS.heroBackdrop,
            videoObjectUrl: selectedFile ? URL.createObjectURL(selectedFile) : undefined,
            status: 'pending',
            createdAt: new Date().toISOString().slice(0, 10),
          };
          onAddSubmission(created);
          setTitle('');
          setDescription('');
          setSelectedFile(null);
          if (previewUrl) {
            URL.revokeObjectURL(previewUrl);
            setPreviewUrl(null);
          }
          setFeedback('Saved to local preview queue as Pending.');
          return null;
        }
        return Math.min(100, prev + 23);
      });
    }, 180);
  };

  if (!profile.signedIn) {
    return (
      <div className="animate-view-enter mx-auto max-w-2xl py-8">
        <div className="glass-panel space-y-5 rounded-3xl p-8 text-center sm:p-12">
          <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl border border-white/15 bg-white/6 text-[#22D3EE]">
            <Lock className="h-5 w-5" />
          </div>
          <h1 className="font-display text-2xl font-bold text-[#F7F5FF] sm:text-3xl">
            Account Required to Upload
          </h1>
          <p className="mx-auto max-w-md text-sm leading-relaxed text-[#B8B0D4]">
            Visitors can freely browse edits, clocks, and About. Sign in with a local preview account to test video selection and submission status tracking. Real Firebase Auth and Storage connect in Stage 3.
          </p>
          <button
            type="button"
            onClick={onOpenAuth}
            className="min-h-[46px] rounded-xl bg-[#E83E9E] px-6 py-2.5 text-sm font-semibold text-white transition-colors hover:bg-[#d62e8e]"
          >
            Sign In to Preview Upload
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="animate-view-enter space-y-12">
      <div className="space-y-2">
        <h1 className="font-display text-3xl font-extrabold text-[#F7F5FF] sm:text-4xl">
          Upload Your Edit
        </h1>
        <p className="max-w-2xl text-sm leading-relaxed text-[#B8B0D4] sm:text-base">
          Interactive local preview mode. Cloud uploads, storage buckets, and real moderation sync arrive in Stages 3–4 after you approve Firebase setup.
        </p>
      </div>

      <div className="grid gap-8 lg:grid-cols-12">
        <form onSubmit={handleSubmit} className="glass-panel space-y-5 rounded-2xl p-6 lg:col-span-7">
          <button
            type="button"
            onClick={() => inputRef.current?.click()}
            className="flex min-h-[140px] w-full flex-col items-center justify-center gap-2 rounded-2xl border border-dashed border-white/25 bg-[#161224]/60 p-6 text-center transition-colors hover:border-[#22D3EE]"
          >
            <UploadCloud className="h-7 w-7 text-[#22D3EE]" />
            <p className="text-sm font-semibold text-[#F7F5FF]">
              {selectedFile ? selectedFile.name : 'Choose a local video file'}
            </p>
            <p className="text-xs text-[#B8B0D4]">
              MP4, MOV, or WebM · Stays strictly in your browser during preview
            </p>
          </button>
          <input
            ref={inputRef}
            type="file"
            accept="video/*"
            className="sr-only"
            onChange={handleFileChange}
          />

          {previewUrl && (
            <div className="overflow-hidden rounded-xl border border-white/12 bg-black">
              <video src={previewUrl} controls playsInline className="aspect-video w-full object-contain" />
            </div>
          )}

          <div className="grid gap-4 sm:grid-cols-2">
            <label className="block space-y-1.5 sm:col-span-2">
              <span className="text-xs font-medium text-[#B8B0D4]">Edit title</span>
              <input
                type="text"
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                placeholder="Night Skyline Remix"
                className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-3 text-sm text-[#F7F5FF] placeholder:text-[#7c7399] focus:border-[#22D3EE] focus:outline-none"
              />
            </label>

            <label className="block space-y-1.5 sm:col-span-2">
              <span className="text-xs font-medium text-[#B8B0D4]">Category</span>
              <select
                value={category}
                onChange={(e) =>
                  setCategory(e.target.value as Exclude<EditCategory, 'All'>)
                }
                className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-3 text-sm text-[#F7F5FF] focus:border-[#22D3EE] focus:outline-none"
              >
                {UPLOAD_CATEGORIES.map((cat) => (
                  <option key={cat} value={cat} className="bg-[#161224]">
                    {cat}
                  </option>
                ))}
              </select>
            </label>

            <label className="block space-y-1.5 sm:col-span-2">
              <span className="text-xs font-medium text-[#B8B0D4]">Description</span>
              <textarea
                rows={3}
                value={description}
                onChange={(e) => setDescription(e.target.value)}
                placeholder="Describe the color grading, rhythm, or creative direction."
                className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-3 text-sm text-[#F7F5FF] placeholder:text-[#7c7399] focus:border-[#22D3EE] focus:outline-none"
              />
            </label>
          </div>

          {progress !== null && (
            <div className="space-y-2">
              <div className="flex items-center justify-between text-xs text-[#CFC8E8]">
                <span>Local preview upload</span>
                <span className="font-mono tabular-nums">{progress}%</span>
              </div>
              <div className="h-2 overflow-hidden rounded-full bg-white/10">
                <div
                  className="h-full rounded-full bg-gradient-to-r from-[#22D3EE] via-[#8B5CF6] to-[#E83E9E] transition-all duration-150"
                  style={{ width: `${progress}%` }}
                />
              </div>
            </div>
          )}

          {feedback && (
            <p className="text-xs font-medium text-[#22D3EE]" role="status">
              {feedback}
            </p>
          )}

          <button
            type="submit"
            disabled={progress !== null}
            className="min-h-[46px] w-full rounded-xl bg-gradient-to-r from-[#E83E9E] to-[#8B5CF6] px-5 py-3 text-sm font-semibold text-white transition-opacity hover:opacity-92 disabled:opacity-50"
          >
            Submit to Local Queue
          </button>
        </form>

        <div className="glass-panel flex flex-col gap-5 rounded-2xl p-6 lg:col-span-5">
          <div className="space-y-1">
            <h2 className="font-display text-lg font-bold text-[#F7F5FF]">
              Submission Status
            </h2>
            <p className="text-xs text-[#B8B0D4]">
              Review states: pending, approved, and rejected.
            </p>
          </div>

          {userSubmissions.length === 0 ? (
            <p className="py-6 text-sm text-[#B8B0D4]">
              No submissions yet. Send a draft to test the review lifecycle.
            </p>
          ) : (
            <div className="divide-y divide-white/10">
              {userSubmissions.map((item) => (
                <div key={item.id} className="space-y-1 py-4 first:pt-0 last:pb-0">
                  <p className="text-sm font-semibold text-[#F7F5FF]">{item.title}</p>
                  <p className="text-xs text-[#B8B0D4]">
                    {item.category}
                    <span aria-hidden="true"> · </span>
                    <span className="font-mono tabular-nums">{item.createdAt}</span>
                    <span aria-hidden="true"> · </span>
                    <span
                      className={
                        item.status === 'approved'
                          ? 'font-semibold text-[#22D3EE]'
                          : item.status === 'rejected'
                            ? 'font-semibold text-[#FB923C]'
                            : 'font-semibold text-[#E83E9E]'
                      }
                    >
                      {item.status.charAt(0).toUpperCase() + item.status.slice(1)}
                    </span>
                  </p>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
