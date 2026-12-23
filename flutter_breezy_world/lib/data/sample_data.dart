import '../models/edit_item.dart';
import '../models/world_city.dart';
import '../theme/breezy_colors.dart';

const List<String> editCategories = [
  'All',
  'Street Motion',
  'Glitch Art',
  'Graffiti',
  'Cyberpunk',
];

const List<WorldCity> worldCities = [
  WorldCity(
    id: 'algeria',
    city: 'Algiers',
    country: 'Algeria',
    timeZone: 'Africa/Algiers',
    isPrimary: true,
    accent: BreezyColors.cyan,
  ),
  WorldCity(
    id: 'london',
    city: 'London',
    country: 'United Kingdom',
    timeZone: 'Europe/London',
    accent: BreezyColors.violet,
  ),
  WorldCity(
    id: 'paris',
    city: 'Paris',
    country: 'France',
    timeZone: 'Europe/Paris',
    accent: BreezyColors.magenta,
  ),
  WorldCity(
    id: 'newyork',
    city: 'New York',
    country: 'United States',
    timeZone: 'America/New_York',
    accent: BreezyColors.electricBlue,
  ),
  WorldCity(
    id: 'tokyo',
    city: 'Tokyo',
    country: 'Japan',
    timeZone: 'Asia/Tokyo',
    accent: BreezyColors.orange,
  ),
  WorldCity(
    id: 'dubai',
    city: 'Dubai',
    country: 'United Arab Emirates',
    timeZone: 'Asia/Dubai',
    accent: BreezyColors.magenta,
  ),
];

final List<EditItem> initialEdits = [
  const EditItem(
    id: 'edit-01',
    title: 'After-Hours Boulevard',
    description:
        'Wet asphalt light-streak edit cutting between electric cyan reflections, low-shutter street motion, and warm amber lens trails.',
    creator: 'Amine K.',
    creatorHandle: '@amine.motion',
    category: 'Cyberpunk',
    duration: '01:42',
    year: '2026',
    createdAt: '2026-12-18',
    isFeatured: true,
    status: SubmissionStatus.approved,
  ),
  const EditItem(
    id: 'edit-02',
    title: 'Chrome Courtyard Study',
    description:
        'Layered graffiti pigment study capturing spray texture, metallic drips, and sculptural spotlighting inside a plum concrete courtyard.',
    creator: 'Nadia B.',
    creatorHandle: '@nadiab.art',
    category: 'Graffiti',
    duration: '02:08',
    year: '2026',
    createdAt: '2026-12-14',
    isFeatured: true,
    status: SubmissionStatus.approved,
  ),
  const EditItem(
    id: 'edit-03',
    title: 'Pixel Arch Corridor',
    description:
        'Experimental arcade-inspired loop exploring symmetrical smoked-glass arches, reactive mosaic light blocks, and subtle glitch cadence.',
    creator: 'Youssef M.',
    creatorHandle: '@youssefvfx',
    category: 'Glitch Art',
    duration: '01:15',
    year: '2026',
    createdAt: '2026-12-10',
    isFeatured: true,
    status: SubmissionStatus.approved,
  ),
  const EditItem(
    id: 'edit-04',
    title: 'Twilight Atrium Cut',
    description:
        'Wide architectural montage moving through neon-lit concrete balconies, violet glass ceilings, and reflected color pools.',
    creator: 'Lina S.',
    creatorHandle: '@linascreens',
    category: 'Street Motion',
    duration: '02:24',
    year: '2026',
    createdAt: '2026-12-06',
    status: SubmissionStatus.approved,
  ),
  const EditItem(
    id: 'edit-05',
    title: 'Midnight Frame Draft',
    description:
        'Sample pending submission ready for preview in the moderation queue during Stage 2 testing.',
    creator: 'Rami D.',
    creatorHandle: '@ramicuts',
    category: 'Glitch Art',
    duration: '00:58',
    year: '2026',
    createdAt: '2026-12-22',
    status: SubmissionStatus.pending,
  ),
];

class CreativePillar {
  final String index;
  final String title;
  final String description;
  final int colorValue;

  const CreativePillar({
    required this.index,
    required this.title,
    required this.description,
    required this.colorValue,
  });
}

const List<CreativePillar> creativePillars = [
  CreativePillar(
    index: '01',
    title: 'Colorful Futuristic Street Art',
    description:
        'Raw urban energy translated onto illuminated plum-charcoal architecture with high-chroma pigment projections.',
    colorValue: 0xFFFB923C,
  ),
  CreativePillar(
    index: '02',
    title: 'Cyberpunk Neon Universe',
    description:
        'Violet, magenta, cyan, and electric blue light sources cutting across smoked glass without falling into flat black voids.',
    colorValue: 0xFF22D3EE,
  ),
  CreativePillar(
    index: '03',
    title: 'Graffiti × Modern Luxury',
    description:
        'Monumental expressive typography paired with calm spacing, crisp glass surfaces, and gallery-grade framing.',
    colorValue: 0xFFE83E9E,
  ),
  CreativePillar(
    index: '04',
    title: 'Experimental Digital Glitch',
    description:
        'Subtle retro pixel-art motes, gentle chromatic drift, and fluid motion transitions that feel alive without noise.',
    colorValue: 0xFF8B5CF6,
  ),
];

const List<Map<String, String>> roadmapStages = [
  {
    'stage': 'Stage 1',
    'title': 'Project Structure, Theme & Navigation',
    'status': 'Complete',
  },
  {
    'stage': 'Stage 2',
    'title': 'Functional Screens, Gallery, Clocks & Admin Preview',
    'status': 'Active now',
  },
  {
    'stage': 'Stage 3',
    'title': 'Firebase Auth, Firestore & Video Storage',
    'status': 'Pending approval',
  },
  {
    'stage': 'Stage 4',
    'title': 'Cloud Uploads, Moderation & Admin Security Rules',
    'status': 'Upcoming',
  },
  {
    'stage': 'Stage 5',
    'title': 'Device Testing & Release Android APK',
    'status': 'Upcoming',
  },
];
