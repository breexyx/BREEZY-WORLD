import { ArrowRight, Play } from 'lucide-react';
import { ASSETS } from '../data/universe';
import type { AppRoute, VideoEdit } from '../types';
import { LogoShowcase } from './LogoShowcase';

interface HomeViewProps {
  logoDataUrl: string | null;
  onLogoChange: (dataUrl: string | null) => void;
  featuredEdits: VideoEdit[];
  onNavigate: (route: AppRoute) => void;
  onSelectEdit: (edit: VideoEdit) => void;
}

export function HomeView({
  logoDataUrl,
  onLogoChange,
  featuredEdits,
  onNavigate,
  onSelectEdit,
}: HomeViewProps) {
  return (
    <div className="animate-view-enter space-y-16">
      {/* Split Hero: Illuminated digital-art gallery anchor */}
      <section className="relative overflow-hidden rounded-3xl border border-white/12 bg-[#211A38]/65">
        <img
          src={ASSETS.heroBackdrop}
          alt="Illuminated futuristic digital art gallery atrium with violet, magenta, cyan and orange light"
          referrerPolicy="no-referrer"
          className="absolute inset-0 h-full w-full object-cover opacity-38"
        />
        <div
          aria-hidden="true"
          className="absolute inset-0 bg-gradient-to-r from-[#161224]/92 via-[#1c1532]/78 to-[#161224]/86"
        />

        <div className="relative grid items-stretch gap-10 p-6 sm:p-10 lg:grid-cols-12 lg:gap-12 lg:p-14">
          <div className="flex flex-col justify-center space-y-6 lg:col-span-6">
            <p className="text-xs font-medium tracking-wide text-[#22D3EE]">
              Stage 1 Foundation · Open Universe
            </p>
            <h1
              className="font-display text-[#F7F5FF]"
              style={{
                fontSize: 'clamp(2.15rem, 4.4vw, 3.65rem)',
                lineHeight: 1.08,
                textWrap: 'balance',
              }}
            >
              Enter a Living Street-Art Dimension
            </h1>
            <p className="max-w-xl text-base leading-relaxed text-[#CFC8E8]">
              BREEZY WORLD fuses colorful futuristic street art, cyberpunk neon lighting, luxury graffiti, and subtle glitch motion into one curated digital space—open to every visitor with no forced registration.
            </p>
            <div className="flex flex-wrap items-center gap-4 pt-2">
              <button
                type="button"
                onClick={() => onNavigate('edits')}
                className="inline-flex min-h-[48px] items-center gap-2.5 whitespace-nowrap rounded-xl bg-gradient-to-r from-[#E83E9E] to-[#8B5CF6] px-6 py-3 text-sm font-semibold text-white shadow-[0_14px_34px_-12px_rgba(232,62,158,0.6)] transition-transform duration-150 hover:scale-[1.02] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#22D3EE]"
              >
                Enter World
                <ArrowRight className="h-4 w-4" />
              </button>
              <button
                type="button"
                onClick={() => onNavigate('clock')}
                className="min-h-[48px] whitespace-nowrap rounded-xl border border-white/15 bg-white/6 px-5 py-3 text-sm font-medium text-[#F7F5FF] transition-colors hover:bg-white/14 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#22D3EE]"
              >
                World Clocks
              </button>
            </div>
          </div>

          <div className="flex flex-col justify-center lg:col-span-6">
            <LogoShowcase logoDataUrl={logoDataUrl} onLogoChange={onLogoChange} />
          </div>
        </div>
      </section>

      {/* Editorial strip: Clean unboxed metrics */}
      <section className="grid gap-6 border-y border-white/10 py-6 sm:grid-cols-3">
        <div className="space-y-1">
          <p className="font-mono text-2xl font-semibold tabular-nums text-[#22D3EE]">
            6 Zones
          </p>
          <p className="text-sm text-[#B8B0D4]">
            Live 12-hour world clocks led by Algeria
          </p>
        </div>
        <div className="space-y-1">
          <p className="font-mono text-2xl font-semibold tabular-nums text-[#E83E9E]">
            {featuredEdits.length} Featured
          </p>
          <p className="text-sm text-[#B8B0D4]">
            Curated public visual edits ready to preview
          </p>
        </div>
        <div className="space-y-1">
          <p className="font-mono text-2xl font-semibold tabular-nums text-[#FB923C]">
            Stage 1 / 5
          </p>
          <p className="text-sm text-[#B8B0D4]">
            Flutter starter files & theme system complete
          </p>
        </div>
      </section>

      {/* Featured Video Edits */}
      <section className="space-y-6">
        <div className="flex flex-wrap items-end justify-between gap-4">
          <div className="space-y-1.5">
            <h2 className="font-display text-2xl font-bold text-[#F7F5FF] sm:text-3xl">
              Featured Edits
            </h2>
            <p className="text-sm text-[#B8B0D4]">
              Public gallery previews accessible immediately without an account.
            </p>
          </div>
          <button
            type="button"
            onClick={() => onNavigate('edits')}
            className="inline-flex min-h-[40px] items-center gap-1.5 whitespace-nowrap text-sm font-medium text-[#22D3EE] transition-colors hover:text-[#F7F5FF]"
          >
            View all edits
            <ArrowRight className="h-4 w-4" />
          </button>
        </div>

        <div className="grid gap-6 md:grid-cols-3">
          {featuredEdits.map((edit) => (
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
                  className="absolute inset-0 bg-gradient-to-t from-[#161224]/82 via-[#161224]/18 to-transparent"
                />
                <span className="absolute bottom-3 right-3 flex h-10 w-10 items-center justify-center rounded-full bg-[#161224]/75 text-[#F7F5FF] backdrop-blur-md transition-colors group-hover:bg-[#E83E9E]">
                  <Play className="ml-0.5 h-4 w-4 fill-current" />
                </span>
              </div>

              <div className="flex flex-1 flex-col gap-2 p-5">
                <p className="text-xs text-[#B8B0D4]">
                  {edit.category}
                  <span aria-hidden="true"> · </span>
                  <span className="font-mono tabular-nums">{edit.duration}</span>
                </p>
                <h3 className="font-display text-base font-bold text-[#F7F5FF] transition-colors group-hover:text-[#22D3EE]">
                  {edit.title}
                </h3>
                <p className="text-sm text-[#B8B0D4]">{edit.creatorName}</p>
              </div>
            </button>
          ))}
        </div>
      </section>
    </div>
  );
}
