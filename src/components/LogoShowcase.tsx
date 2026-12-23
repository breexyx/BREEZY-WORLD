import { useRef, type ChangeEvent } from 'react';
import { ImagePlus, Trash2 } from 'lucide-react';

interface LogoShowcaseProps {
  logoDataUrl: string | null;
  onLogoChange: (dataUrl: string | null) => void;
}

/**
 * Displays the user's original uploaded logo asset untouched with transparent
 * background preserved. Adds ambient cinematic light sweep & reflections around
 * the frame without modifying, redrawing, or distorting the logo artwork.
 */
export function LogoShowcase({ logoDataUrl, onLogoChange }: LogoShowcaseProps) {
  const fileInputRef = useRef<HTMLInputElement | null>(null);

  const handleFile = (e: ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    if (!file.type.startsWith('image/')) return;
    const reader = new FileReader();
    reader.onload = () => {
      if (typeof reader.result === 'string') {
        onLogoChange(reader.result);
      }
    };
    reader.readAsDataURL(file);
    e.target.value = '';
  };

  return (
    <div className="space-y-3">
      <div className="relative overflow-hidden rounded-2xl border border-white/15 bg-[#211A38]/80 p-1 shadow-[0_24px_70px_-24px_rgba(139,92,246,0.45)]">
        {/* Subtle orbiting ambient light ring strictly behind the frame edge */}
        <div
          aria-hidden="true"
          className="animate-orbit-glow pointer-events-none absolute -inset-24 opacity-45"
          style={{
            background:
              'conic-gradient(from 0deg, transparent 0deg, #22D3EE 65deg, transparent 130deg, #E83E9E 220deg, transparent 290deg, #FB923C 340deg, transparent 360deg)',
          }}
        />

        <div className="relative flex min-h-[210px] items-center justify-center overflow-hidden rounded-[13px] bg-[#1b1530]/92 px-6 py-8 backdrop-blur-xl sm:min-h-[250px]">
          <div aria-hidden="true" className="pixel-grid-accent pointer-events-none absolute inset-0 opacity-60" />

          {/* Soft ambient halo behind logo frame */}
          <div
            aria-hidden="true"
            className="pointer-events-none absolute h-40 w-72 rounded-full blur-3xl"
            style={{
              background:
                'radial-gradient(circle, rgba(139,92,246,0.34) 0%, rgba(232,62,158,0.18) 52%, transparent 78%)',
            }}
          />

          {logoDataUrl ? (
            <img
              src={logoDataUrl}
              alt="Original BREEZY WORLD logo"
              referrerPolicy="no-referrer"
              className="relative z-10 max-h-40 w-auto max-w-full object-contain drop-shadow-[0_10px_28px_rgba(34,211,238,0.28)] sm:max-h-48"
            />
          ) : (
            <div className="relative z-10 flex flex-col items-center gap-4 text-center">
              <div className="flex h-12 w-12 items-center justify-center rounded-xl border border-white/15 bg-white/5 text-[#22D3EE]">
                <ImagePlus className="h-5 w-5" />
              </div>
              <div className="max-w-xs space-y-1.5">
                <p className="font-display text-sm font-bold tracking-wide text-[#F7F5FF]">
                  Original Logo Slot
                </p>
                <p className="text-xs leading-relaxed text-[#B8B0D4]">
                  Drop your official transparent PNG, SVG, or WebP file here. It will never be redrawn or altered.
                </p>
              </div>
              <button
                type="button"
                onClick={() => fileInputRef.current?.click()}
                className="min-h-[42px] whitespace-nowrap rounded-lg bg-white/10 px-4 py-2 text-xs font-semibold text-[#F7F5FF] transition-colors hover:bg-white/20 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#22D3EE]"
              >
                Load Logo File
              </button>
            </div>
          )}

          {/* Cinematic light sweep across the frame without modifying the artwork */}
          <div
            aria-hidden="true"
            className="animate-logo-sweep pointer-events-none absolute inset-y-0 left-0 z-20 w-24"
            style={{
              background:
                'linear-gradient(90deg, transparent 0%, rgba(255,255,255,0.16) 45%, rgba(34,211,238,0.12) 60%, transparent 100%)',
            }}
          />
        </div>
      </div>

      <input
        ref={fileInputRef}
        type="file"
        accept="image/png,image/svg+xml,image/webp,image/jpeg"
        className="sr-only"
        onChange={handleFile}
      />

      {logoDataUrl && (
        <div className="flex items-center justify-end gap-4 text-xs text-[#B8B0D4]">
          <button
            type="button"
            onClick={() => fileInputRef.current?.click()}
            className="font-medium text-[#22D3EE] transition-colors hover:text-[#F7F5FF] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#22D3EE]"
          >
            Replace logo
          </button>
          <span aria-hidden="true" className="text-white/25">
            ·
          </span>
          <button
            type="button"
            onClick={() => onLogoChange(null)}
            className="inline-flex items-center gap-1.5 font-medium text-[#B8B0D4] transition-colors hover:text-[#FB923C] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#FB923C]"
          >
            <Trash2 className="h-3.5 w-3.5" />
            Remove
          </button>
        </div>
      )}
    </div>
  );
}
