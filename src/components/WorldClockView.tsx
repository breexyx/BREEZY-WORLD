import { useEffect, useState } from 'react';
import { WORLD_CITIES } from '../data/universe';

function formatClock(now: Date, timeZone: string) {
  const timeParts = new Intl.DateTimeFormat('en-US', {
    timeZone,
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit',
    hour12: true,
  }).formatToParts(now);

  const hour = timeParts.find((p) => p.type === 'hour')?.value ?? '12';
  const minute = timeParts.find((p) => p.type === 'minute')?.value ?? '00';
  const second = timeParts.find((p) => p.type === 'second')?.value ?? '00';
  const dayPeriod = timeParts.find((p) => p.type === 'dayPeriod')?.value ?? 'AM';

  const dateLabel = new Intl.DateTimeFormat('en-US', {
    timeZone,
    weekday: 'short',
    month: 'short',
    day: 'numeric',
  }).format(now);

  const zoneShort =
    new Intl.DateTimeFormat('en-US', {
      timeZone,
      timeZoneName: 'shortOffset',
    })
      .formatToParts(now)
      .find((p) => p.type === 'timeZoneName')?.value ?? '';

  return { hour, minute, second, dayPeriod, dateLabel, zoneShort };
}

export function WorldClockView() {
  const [now, setNow] = useState<Date>(() => new Date());

  useEffect(() => {
    const id = window.setInterval(() => setNow(new Date()), 1000);
    return () => window.clearInterval(id);
  }, []);

  const primary = WORLD_CITIES.find((c) => c.isPrimary) ?? WORLD_CITIES[0];
  const secondary = WORLD_CITIES.filter((c) => c.id !== primary.id);
  const pTime = formatClock(now, primary.timeZone);

  return (
    <div className="animate-view-enter space-y-10">
      <div className="space-y-2">
        <h1 className="font-display text-3xl font-extrabold text-[#F7F5FF] sm:text-4xl">
          World Clock
        </h1>
        <p className="max-w-2xl text-sm leading-relaxed text-[#B8B0D4] sm:text-base">
          Real-time 12-hour AM/PM clocks anchored to Algeria with IANA timezone identifiers and automatic daylight-saving updates.
        </p>
      </div>

      {/* Primary Clock: Algeria */}
      <section className="relative overflow-hidden rounded-3xl border border-white/15 bg-gradient-to-br from-[#2b1f4c]/90 via-[#211A38]/88 to-[#172840]/90 p-7 sm:p-10">
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -right-24 -top-24 h-72 w-72 rounded-full opacity-30 blur-3xl"
          style={{ background: 'radial-gradient(circle, #22D3EE 0%, transparent 70%)' }}
        />

        <div className="relative flex flex-col justify-between gap-6 lg:flex-row lg:items-end">
          <div className="space-y-2">
            <p className="text-xs font-medium text-[#22D3EE]">
              Primary Timezone · {primary.timeZone}
            </p>
            <h2 className="font-display text-3xl font-extrabold text-[#F7F5FF] sm:text-4xl">
              {primary.city}, {primary.country}
            </h2>
            <p className="text-sm text-[#CFC8E8]">
              {pTime.dateLabel}
              <span aria-hidden="true"> · </span>
              <span className="font-mono">{pTime.zoneShort}</span>
            </p>
          </div>

          <div className="flex items-baseline gap-2.5 font-mono tabular-nums">
            <span className="text-5xl font-semibold tracking-tight text-[#F7F5FF] sm:text-6xl lg:text-7xl">
              {pTime.hour}:{pTime.minute}
            </span>
            <div className="flex flex-col leading-none">
              <span className="text-xl font-semibold text-[#22D3EE] sm:text-2xl">
                {pTime.second}
              </span>
              <span className="mt-1 text-sm font-semibold text-[#B8B0D4]">
                {pTime.dayPeriod}
              </span>
            </div>
          </div>
        </div>
      </section>

      {/* Secondary Cities */}
      <section className="grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
        {secondary.map((city) => {
          const t = formatClock(now, city.timeZone);
          return (
            <div
              key={city.id}
              className="glass-panel flex flex-col justify-between gap-6 rounded-2xl p-6"
            >
              <div className="space-y-1">
                <p className="text-xs text-[#B8B0D4]">
                  {city.country}
                  <span aria-hidden="true"> · </span>
                  <span className="font-mono">{t.zoneShort}</span>
                </p>
                <h3 className="font-display text-xl font-bold text-[#F7F5FF]">
                  {city.city}
                </h3>
                <p className="font-mono text-xs text-[#9c94b8]">{city.timeZone}</p>
              </div>

              <div className="space-y-1">
                <p className="font-mono text-3xl font-semibold tabular-nums text-[#F7F5FF] sm:text-4xl">
                  {t.hour}:{t.minute}
                  <span className="ml-1.5 text-lg" style={{ color: city.accent }}>
                    {t.second}
                  </span>
                  <span className="ml-2 text-sm text-[#B8B0D4]">{t.dayPeriod}</span>
                </p>
                <p className="text-xs text-[#B8B0D4]">{t.dateLabel}</p>
              </div>
            </div>
          );
        })}
      </section>
    </div>
  );
}
