import { useEffect, useState } from 'react';
import { AboutView } from './components/AboutView';
import { AuthModal } from './components/AuthModal';
import { EditsView } from './components/EditsView';
import { HomeView } from './components/HomeView';
import { MobileBottomNav, TopNav } from './components/NavigationChrome';
import { PixelParticles } from './components/PixelParticles';
import { ProfileView } from './components/ProfileView';
import { UploadView } from './components/UploadView';
import { VideoPreviewModal } from './components/VideoPreviewModal';
import { WorldClockView } from './components/WorldClockView';
import { ASSETS, INITIAL_EDITS } from './data/universe';
import type {
  AppRoute,
  LocalProfile,
  SubmissionStatus,
  VideoEdit,
} from './types';

const LOGO_STORAGE_KEY = 'breezy_world_original_logo';
const PROFILE_STORAGE_KEY = 'breezy_world_local_profile';
const EDITS_STORAGE_KEY = 'breezy_world_local_edits';

const DEFAULT_PROFILE: LocalProfile = {
  signedIn: false,
  isAdminPreview: false,
  displayName: 'Breezy Creator',
  username: '@breezycreator',
  bio: 'Visual artist exploring futuristic street motion, graffiti pigments, and digital glitch cinema.',
  email: 'creator@breezyworld.preview',
  avatarUrl: ASSETS.artistPortrait,
};

export default function App() {
  const [activeRoute, setActiveRoute] = useState<AppRoute>('home');
  const [authOpen, setAuthOpen] = useState(false);
  const [selectedEdit, setSelectedEdit] = useState<VideoEdit | null>(null);
  const [edits, setEdits] = useState<VideoEdit[]>(() => {
    try {
      const saved = window.localStorage.getItem(EDITS_STORAGE_KEY);
      if (saved) {
        const parsed = JSON.parse(saved) as VideoEdit[];
        if (Array.isArray(parsed) && parsed.length > 0) return parsed;
      }
    } catch {
      // Fallback to initial curated edits
    }
    return INITIAL_EDITS;
  });

  const [logoDataUrl, setLogoDataUrl] = useState<string | null>(() => {
    try {
      return window.localStorage.getItem(LOGO_STORAGE_KEY);
    } catch {
      return null;
    }
  });

  const [profile, setProfile] = useState<LocalProfile>(() => {
    try {
      const saved = window.localStorage.getItem(PROFILE_STORAGE_KEY);
      if (saved) return { ...DEFAULT_PROFILE, ...JSON.parse(saved) };
    } catch {
      // Fallback to default visitor profile
    }
    return DEFAULT_PROFILE;
  });

  useEffect(() => {
    try {
      if (logoDataUrl) window.localStorage.setItem(LOGO_STORAGE_KEY, logoDataUrl);
      else window.localStorage.removeItem(LOGO_STORAGE_KEY);
    } catch {
      // Ignore storage quota limits for large files
    }
  }, [logoDataUrl]);

  useEffect(() => {
    try {
      window.localStorage.setItem(PROFILE_STORAGE_KEY, JSON.stringify(profile));
    } catch {
      // Ignore storage failures
    }
  }, [profile]);

  useEffect(() => {
    try {
      const serializable = edits.map(({ videoObjectUrl: _ignored, ...rest }) => rest);
      window.localStorage.setItem(EDITS_STORAGE_KEY, JSON.stringify(serializable));
    } catch {
      // Ignore storage failures
    }
  }, [edits]);

  const handleNavigate = (route: AppRoute) => {
    setActiveRoute(route);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleUpdateProfile = (next: Partial<LocalProfile>) => {
    setProfile((prev) => ({ ...prev, ...next }));
  };

  const handleSignOut = () => {
    setProfile({ ...DEFAULT_PROFILE, signedIn: false, isAdminPreview: false });
  };

  const handleAddSubmission = (submission: VideoEdit) => {
    setEdits((prev) => [submission, ...prev]);
  };

  const handleModerateEdit = (id: string, status: SubmissionStatus) => {
    setEdits((prev) =>
      prev.map((item) => (item.id === id ? { ...item, status } : item)),
    );
  };

  const handleDeleteEdit = (id: string) => {
    setEdits((prev) => prev.filter((item) => item.id !== id));
  };

  const featuredEdits = edits
    .filter((item) => item.status === 'approved' && item.isFeatured)
    .slice(0, 3);

  const userSubmissions = edits.filter(
    (item) => item.creatorHandle === profile.username,
  );

  return (
    <div className="relative min-h-screen overflow-x-clip">
      <PixelParticles />

      <div className="relative z-10 flex min-h-screen flex-col">
        <TopNav
          activeRoute={activeRoute}
          onNavigate={handleNavigate}
          profile={profile}
          onOpenAuth={() => setAuthOpen(true)}
        />

        <main className="mx-auto w-full max-w-7xl flex-1 px-4 pb-28 pt-8 sm:px-6 md:pb-16 lg:px-8 lg:pt-10">
          {activeRoute === 'home' && (
            <HomeView
              logoDataUrl={logoDataUrl}
              onLogoChange={setLogoDataUrl}
              featuredEdits={featuredEdits}
              onNavigate={handleNavigate}
              onSelectEdit={setSelectedEdit}
            />
          )}
          {activeRoute === 'edits' && (
            <EditsView edits={edits} onSelectEdit={setSelectedEdit} />
          )}
          {activeRoute === 'upload' && (
            <UploadView
              profile={profile}
              userSubmissions={userSubmissions}
              onOpenAuth={() => setAuthOpen(true)}
              onAddSubmission={handleAddSubmission}
            />
          )}
          {activeRoute === 'clock' && <WorldClockView />}
          {activeRoute === 'about' && <AboutView />}
          {activeRoute === 'profile' && (
            <ProfileView
              profile={profile}
              edits={edits}
              onUpdateProfile={handleUpdateProfile}
              onSignOut={handleSignOut}
              onOpenAuth={() => setAuthOpen(true)}
              onModerateEdit={handleModerateEdit}
              onDeleteEdit={handleDeleteEdit}
            />
          )}
        </main>

        <footer className="hidden border-t border-white/10 py-6 md:block">
          <div className="mx-auto flex max-w-7xl items-center justify-between px-6 text-xs text-[#9c94b8] lg:px-8">
            <p>BREEZY WORLD · Stage 1 Design System & Navigation Preview</p>
            <p>Flutter starter files available in /flutter_breezy_world</p>
          </div>
        </footer>
      </div>

      <MobileBottomNav activeRoute={activeRoute} onNavigate={handleNavigate} />

      <AuthModal
        open={authOpen}
        onClose={() => setAuthOpen(false)}
        onSignIn={handleUpdateProfile}
      />

      <VideoPreviewModal
        edit={selectedEdit}
        onClose={() => setSelectedEdit(null)}
      />
    </div>
  );
}
