import { useState } from 'react';
import { Play } from 'lucide-react';
import { EDIT_CATEGORIES } from '../data/universe';
import type { EditCategory, VideoEdit } from '../types';

interface EditsViewProps {
  edits: VideoEdit[];
  onSelectEdit: (edit: VideoEdit) => void;
}

export function EditsView({ edits, onSelectEdit }: EditsViewProps) {
  const [category, setCategory] = useState<EditCategory>('All');

  const publicEdits = edits.filter((item) => item.status === 'approved');
  const filtered =
    category === 'All'
      ? publicEdits
      : publicEdits.filter((item) => item.category === category);

  return (
    <div className="animate-view-enter space-y-10">
      <div className="flex flex-col justify-between gap-6 lg:flex-row lg:items-end">
        <div className="space-y-2">
          <h1 className="font-display text-3xl font-extrabold text-[#F7F5FF] sm:text-4xl">
            Edits Gallery
          </h1>
          <p className="max-w-2xl text-sm leading-relaxed text-[#B8B0D4] sm:text-base">
            Curated public visual edits across street motion, graffiti, glitch experiments, and neon cinema. Open to everyone without registration.
          </p>
        </div>

        {/* Interactive segmented filter tabs */}
        <div
          role="tablist"
          aria-label="Filter edits by category"
          className="flex flex-wrap gap-1.5 rounded-xl border border-white/10 bg-[#211A38]/80 p-1.5"
        >
          {EDIT_CATEGORIES.map((cat) => {
            const active = category === cat;
            return (
              <button
                key={cat}
                role="tab"
                aria-selected={active}
                type="button"
                onClick={() => setCategory(cat)}
                className={`min-h-[38px] shrink-0 whitespace-nowrap rounded-lg px-3.5 py-1.5 text-xs font-semibold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#22D3EE] ${
                  active
                    ? 'bg-gradient-to-r from-[#8B5CF6] to-[#E83E9E] text-white'
                    : 'text-[#B8B0D4] hover:bg-white/6 hover:text-[#F7F5FF]'
                }`}
              >
                {cat}
              </button>
            );
          })}
        </div>
      </div>

      {filtered.length === 0 ? (
        <div className="glass-panel rounded-2xl p-10 text-center">
          <p className="font-display text-lg font-bold text-[#F7F5FF]">
            No approved edits in {category}
          </p>
          <p className="mt-2 text-sm text-[#B8B0D4]">
            Choose another category or submit a local preview edit in the Upload tab.
          </p>
        </div>
      ) : (
        <div className="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
          {filtered.map((edit) => (
            <button
              key={edit.id}
              type="button"
              onClick={() => onSelectEdit(edit)}
              className="group glass-panel flex flex-col overflow-hidden rounded-2xl text-left transition-transform duration-200 hover:-translate-y-1 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#22D3EE]"
            >
              <div className="relative aspect-video w-full overflow-hidden bg-[#2a2147]">
                <img
                  src={edit.thumbnail}
                  alt={edit.title}
                  referrerPolicy="no-referrer"
                  className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-105"
                />
                <div
                  aria-hidden="true"
                  className="absolute inset-0 bg-gradient-to-t from-[#161224]/82 via-transparent to-transparent"
                />
                <span className="absolute bottom-3 right-3 flex h-11 w-11 items-center justify-center rounded-full bg-[#161224]/78 text-[#F7F5FF] backdrop-blur-md transition-colors group-hover:bg-[#22D3EE] group-hover:text-[#161224]">
                  <Play className="ml-0.5 h-4 w-4 fill-current" />
                </span>
              </div>

              <div className="flex flex-1 flex-col gap-2.5 p-5">
                <p className="text-xs text-[#B8B0D4]">
                  {edit.category}
                  <span aria-hidden="true"> · </span>
                  <span className="font-mono tabular-nums">{edit.duration}</span>
                  <span aria-hidden="true"> · </span>
                  <span className="font-mono tabular-nums">{edit.year}</span>
                </p>
                <h2 className="font-display text-lg font-bold text-[#F7F5FF] transition-colors group-hover:text-[#22D3EE]">
                  {edit.title}
                </h2>
                <p className="line-clamp-2 text-sm leading-relaxed text-[#CFC8E8]">
                  {edit.description}
                </p>
                <p className="mt-auto pt-2 text-xs text-[#B8B0D4]">
                  {edit.creatorName}
                  <span aria-hidden="true"> · </span>
                  {edit.creatorHandle}
                </p>
              </div>
            </button>
          ))}
        </div>
      )}
    </div>
  );
}
