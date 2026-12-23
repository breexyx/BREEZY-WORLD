import type { EditCategory, VideoEdit, WorldCity } from '../types';

export const ASSETS = {
  heroBackdrop: '/src/assets/images/breezy_hero_backdrop_1798055839962.jpg',
  neonDrift: '/src/assets/images/edit_neon_drift_1798055839317.jpg',
  graffitiMural: '/src/assets/images/edit_graffiti_mural_1798055839077.jpg',
  arcadeTunnel: '/src/assets/images/edit_arcade_tunnel_1798055841211.jpg',
  artistPortrait: '/src/assets/images/edit_synth_portrait_1798055839959.jpg',
} as const;

export const EDIT_CATEGORIES: EditCategory[] = [
  'All',
  'Street Motion',
  'Glitch Art',
  'Graffiti',
  'Cyberpunk',
];

export const INITIAL_EDITS: VideoEdit[] = [
  {
    id: 'edit-01',
    title: 'After-Hours Boulevard',
    description:
      'Wet asphalt light-streak edit cutting between electric cyan reflections, low-shutter street motion, and warm amber lens trails.',
    creatorName: 'Amine K.',
    creatorHandle: '@amine.motion',
    category: 'Cyberpunk',
    duration: '01:42',
    year: '2026',
    thumbnail: ASSETS.neonDrift,
    status: 'approved',
    createdAt: '2026-12-18',
    isFeatured: true,
  },
  {
    id: 'edit-02',
    title: 'Chrome Courtyard Study',
    description:
      'Layered graffiti pigment study capturing spray texture, metallic drips, and sculptural spotlighting inside a plum concrete courtyard.',
    creatorName: 'Nadia B.',
    creatorHandle: '@nadiab.art',
    category: 'Graffiti',
    duration: '02:08',
    year: '2026',
    thumbnail: ASSETS.graffitiMural,
    status: 'approved',
    createdAt: '2026-12-14',
    isFeatured: true,
  },
  {
    id: 'edit-03',
    title: 'Pixel Arch Corridor',
    description:
      'Experimental arcade-inspired loop exploring symmetrical smoked-glass arches, reactive mosaic light blocks, and subtle glitch cadence.',
    creatorName: 'Youssef M.',
    creatorHandle: '@youssefvfx',
    category: 'Glitch Art',
    duration: '01:15',
    year: '2026',
    thumbnail: ASSETS.arcadeTunnel,
    status: 'approved',
    createdAt: '2026-12-10',
    isFeatured: true,
  },
  {
    id: 'edit-04',
    title: 'Twilight Atrium Cut',
    description:
      'Wide architectural montage moving through neon-lit concrete balconies, violet glass ceilings, and reflected color pools.',
    creatorName: 'Lina S.',
    creatorHandle: '@linascreens',
    category: 'Street Motion',
    duration: '02:24',
    year: '2026',
    thumbnail: ASSETS.heroBackdrop,
    status: 'approved',
    createdAt: '2026-12-06',
  },
  {
    id: 'edit-05',
    title: 'Midnight Frame Draft',
    description:
      'Sample pending submission ready for preview in the moderation queue during Stage 1/2 testing.',
    creatorName: 'Rami D.',
    creatorHandle: '@ramicuts',
    category: 'Glitch Art',
    duration: '00:58',
    year: '2026',
    thumbnail: ASSETS.arcadeTunnel,
    status: 'pending',
    createdAt: '2026-12-22',
  },
];

export const WORLD_CITIES: WorldCity[] = [
  {
    id: 'algeria',
    city: 'Algiers',
    country: 'Algeria',
    timeZone: 'Africa/Algiers',
    isPrimary: true,
    accent: '#22D3EE',
  },
  {
    id: 'london',
    city: 'London',
    country: 'United Kingdom',
    timeZone: 'Europe/London',
    accent: '#8B5CF6',
  },
  {
    id: 'paris',
    city: 'Paris',
    country: 'France',
    timeZone: 'Europe/Paris',
    accent: '#E83E9E',
  },
  {
    id: 'newyork',
    city: 'New York',
    country: 'United States',
    timeZone: 'America/New_York',
    accent: '#3B82F6',
  },
  {
    id: 'tokyo',
    city: 'Tokyo',
    country: 'Japan',
    timeZone: 'Asia/Tokyo',
    accent: '#FB923C',
  },
  {
    id: 'dubai',
    city: 'Dubai',
    country: 'United Arab Emirates',
    timeZone: 'Asia/Dubai',
    accent: '#E83E9E',
  },
];

export const CREATIVE_PILLARS = [
  {
    index: '01',
    title: 'Colorful Futuristic Street Art',
    description:
      'Raw urban energy translated onto illuminated plum-charcoal architecture with high-chroma pigment projections.',
    accent: '#FB923C',
  },
  {
    index: '02',
    title: 'Cyberpunk Neon Universe',
    description:
      'Violet, magenta, cyan, and electric blue light sources cutting across smoked glass without falling into flat black voids.',
    accent: '#22D3EE',
  },
  {
    index: '03',
    title: 'Graffiti × Modern Luxury',
    description:
      'Monumental expressive typography paired with calm spacing, crisp glass surfaces, and museum-grade visual framing.',
    accent: '#E83E9E',
  },
  {
    index: '04',
    title: 'Experimental Digital Glitch',
    description:
      'Subtle retro pixel-art motes, gentle chromatic drift, and fluid motion transitions that reward attention without noise.',
    accent: '#8B5CF6',
  },
];

export const ROADMAP_STAGES = [
  {
    stage: 'Stage 1',
    title: 'Project Structure, Theme & Navigation',
    detail: 'Flutter starter files created in /flutter_breezy_world plus live design system & 6-tab navigation preview.',
    status: 'Active now',
  },
  {
    stage: 'Stage 2',
    title: 'Complete Visual Interface & Sample Content',
    detail: 'Refining all screens, video playback lifecycle, and typography once your original logo assets are provided.',
    status: 'Preview included',
  },
  {
    stage: 'Stage 3',
    title: 'Firebase Auth, Firestore & Video Storage',
    detail: 'Google Sign-In, optional email auth, secure Firestore rules, and cloud storage integration with your approval.',
    status: 'Upcoming',
  },
  {
    stage: 'Stage 4',
    title: 'Uploads, Moderation & Admin Permissions',
    detail: 'End-to-end submission queue, role-verified moderation, and content removal workflows.',
    status: 'Upcoming',
  },
  {
    stage: 'Stage 5',
    title: 'Device Testing & Android APK Build',
    detail: 'Performance profiling, responsive checks, and building your signed Android APK locally with Flutter.',
    status: 'Upcoming',
  },
];
