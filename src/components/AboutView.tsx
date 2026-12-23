import { ASSETS, CREATIVE_PILLARS, ROADMAP_STAGES } from '../data/universe';

const PALETTE = [
  { name: 'Charcoal Plum', hex: '#161224' },
  { name: 'Violet Pulse', hex: '#8B5CF6' },
  { name: 'Magenta Neon', hex: '#E83E9E' },
  { name: 'Cyan Beam', hex: '#22D3EE' },
  { name: 'Electric Blue', hex: '#3B82F6' },
  { name: 'Solar Orange', hex: '#FB923C' },
];

export function AboutView() {
  return (
    <div className="animate-view-enter space-y-14">
      <section className="grid items-stretch gap-8 lg:grid-cols-12">
        <div className="flex flex-col justify-center space-y-5 lg:col-span-7">
          <p className="text-xs font-medium text-[#E83E9E]">
            Creative Identity · Artistic Universe
          </p>
          <h1 className="font-display text-3xl font-extrabold text-[#F7F5FF] sm:text-4xl">
            About BREEZY WORLD
          </h1>
          <p className="max-w-2xl text-base leading-relaxed text-[#CFC8E8]">
            Built to feel like stepping inside a living digital exhibition rather than a generic social feed. Every surface pairs architectural charcoal-violet depth with illuminated color energy, preserving your original logo artwork untouched at the center of the experience.
          </p>
        </div>

        <div className="overflow-hidden rounded-2xl border border-white/12 lg:col-span-5">
          <img
            src={ASSETS.graffitiMural}
            alt="Vibrant contemporary graffiti mural inside a spotlighted concrete courtyard"
            referrerPolicy="no-referrer"
            className="h-full min-h-[240px] w-full object-cover"
          />
        </div>
      </section>

      {/* Four Creative Pillars */}
      <section className="grid gap-5 sm:grid-cols-2">
        {CREATIVE_PILLARS.map((pillar) => (
          <div key={pillar.index} className="glass-panel space-y-3 rounded-2xl p-6">
            <p className="font-mono text-xs font-semibold tabular-nums" style={{ color: pillar.accent }}>
              {pillar.index}. Style Direction
            </p>
            <h2 className="font-display text-xl font-bold text-[#F7F5FF]">
              {pillar.title}
            </h2>
            <p className="text-sm leading-relaxed text-[#CFC8E8]">
              {pillar.description}
            </p>
          </div>
        ))}
      </section>

      {/* Color System */}
      <section className="space-y-4">
        <h2 className="font-display text-2xl font-bold text-[#F7F5FF]">
          Signature Color System
        </h2>
        <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-6">
          {PALETTE.map((swatch) => (
            <div key={swatch.hex} className="space-y-2">
              <div
                className="h-16 w-full rounded-xl border border-white/15"
                style={{ backgroundColor: swatch.hex }}
              />
              <div className="text-xs">
                <p className="font-semibold text-[#F7F5FF]">{swatch.name}</p>
                <p className="font-mono text-[#B8B0D4]">{swatch.hex}</p>
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* Staged Build Roadmap */}
      <section className="space-y-4">
        <h2 className="font-display text-2xl font-bold text-[#F7F5FF]">
          Development Roadmap
        </h2>
        <div className="glass-panel divide-y divide-white/10 rounded-2xl">
          {ROADMAP_STAGES.map((item) => (
            <div
              key={item.stage}
              className="flex flex-col justify-between gap-2 p-5 sm:flex-row sm:items-center sm:gap-6"
            >
              <div className="space-y-1">
                <p className="font-mono text-xs font-semibold text-[#22D3EE]">
                  {item.stage}
                </p>
                <h3 className="font-display text-base font-bold text-[#F7F5FF]">
                  {item.title}
                </h3>
                <p className="text-sm text-[#B8B0D4]">{item.detail}</p>
              </div>
              <span className="shrink-0 whitespace-nowrap text-xs font-medium text-[#CFC8E8]">
                {item.status}
              </span>
            </div>
          ))}
        </div>
      </section>
    </div>
  );
}
