import {
  Clock,
  Film,
  Home,
  Info,
  Upload,
  User,
} from 'lucide-react';
import type { AppRoute, LocalProfile } from '../types';

interface NavigationChromeProps {
  activeRoute: AppRoute;
  onNavigate: (route: AppRoute) => void;
  profile: LocalProfile;
  onOpenAuth: () => void;
}

const NAV_ITEMS: { id: AppRoute; label: string; Icon: typeof Home }[] = [
  { id: 'home', label: 'Home', Icon: Home },
  { id: 'edits', label: 'Edits', Icon: Film },
  { id: 'upload', label: 'Upload', Icon: Upload },
  { id: 'clock', label: 'Clock', Icon: Clock },
  { id: 'about', label: 'About', Icon: Info },
  { id: 'profile', label: 'Profile', Icon: User },
];

export function TopNav({
  activeRoute,
  onNavigate,
  profile,
  onOpenAuth,
}: NavigationChromeProps) {
  return (
    <header className="sticky top-0 z-40 border-b border-white/10 bg-[#161224]/82 backdrop-blur-xl">
      <div className="mx-auto flex h-16 max-w-7xl items-center justify-between gap-8 px-4 sm:px-6 lg:px-8">
        {/* Zone 1: Single-line Brand Wordmark */}
        <button
          type="button"
          onClick={() => onNavigate('home')}
          className="font-display animate-subtle-glitch shrink-0 whitespace-nowrap text-left text-base font-extrabold tracking-tight text-[#F7F5FF] transition-opacity hover:opacity-90 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#22D3EE] sm:text-lg"
        >
          BREEZY WORLD
        </button>

        {/* Zone 2: Clean single-line typography navigation links */}
        <nav
          aria-label="Primary navigation"
          className="hidden items-center gap-6 md:flex lg:gap-7"
        >
          {NAV_ITEMS.map(({ id, label }) => {
            const active = activeRoute === id;
            return (
              <button
                key={id}
                type="button"
                onClick={() => onNavigate(id)}
                className={`relative shrink-0 whitespace-nowrap py-2 text-sm font-medium transition-colors focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#22D3EE] ${
                  active
                    ? 'text-[#F7F5FF]'
                    : 'text-[#B8B0D4] hover:text-[#F7F5FF]'
                }`}
              >
                {label}
                {active && (
                  <span
                    aria-hidden="true"
                    className="absolute inset-x-0 -bottom-[1px] h-[2px] rounded-full bg-gradient-to-r from-[#22D3EE] via-[#E83E9E] to-[#FB923C]"
                  />
                )}
              </button>
            );
          })}
        </nav>

        {/* Zone 3: Single primary action */}
        <div className="flex shrink-0 items-center">
          {profile.signedIn ? (
            <button
              type="button"
              onClick={() => onNavigate('profile')}
              className="min-h-[40px] shrink-0 whitespace-nowrap rounded-lg bg-white/10 px-4 py-2 text-xs font-semibold text-[#F7F5FF] transition-colors hover:bg-white/18 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#22D3EE]"
            >
              {profile.displayName}
            </button>
          ) : (
            <button
              type="button"
              onClick={onOpenAuth}
              className="min-h-[40px] shrink-0 whitespace-nowrap rounded-lg bg-[#E83E9E] px-4 py-2 text-xs font-semibold text-white transition-colors hover:bg-[#d62e8e] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#22D3EE]"
            >
              Sign In
            </button>
          )}
        </div>
      </div>
    </header>
  );
}

export function MobileBottomNav({
  activeRoute,
  onNavigate,
}: Pick<NavigationChromeProps, 'activeRoute' | 'onNavigate'>) {
  return (
    <nav
      aria-label="Mobile navigation"
      className="fixed inset-x-0 bottom-0 z-40 border-t border-white/12 bg-[#161224]/92 backdrop-blur-xl md:hidden"
    >
      <div className="grid h-16 grid-cols-6 items-center">
        {NAV_ITEMS.map(({ id, label, Icon }) => {
          const active = activeRoute === id;
          return (
            <button
              key={id}
              type="button"
              onClick={() => onNavigate(id)}
              className={`flex min-h-[48px] flex-col items-center justify-center gap-1 transition-colors focus-visible:outline-2 focus-visible:outline-inset focus-visible:outline-[#22D3EE] ${
                active ? 'text-[#22D3EE]' : 'text-[#B8B0D4] hover:text-[#F7F5FF]'
              }`}
            >
              <Icon className="h-[19px] w-[19px]" strokeWidth={active ? 2.4 : 1.9} />
              <span className="text-[10px] font-medium leading-none tracking-tight whitespace-nowrap">
                {label}
              </span>
            </button>
          );
        })}
      </div>
    </nav>
  );
}
