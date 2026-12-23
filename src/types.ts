export type AppRoute = 'home' | 'edits' | 'upload' | 'clock' | 'about' | 'profile';

export type EditCategory = 'All' | 'Street Motion' | 'Glitch Art' | 'Graffiti' | 'Cyberpunk';

export type SubmissionStatus = 'pending' | 'approved' | 'rejected';

export interface VideoEdit {
  id: string;
  title: string;
  description: string;
  creatorName: string;
  creatorHandle: string;
  category: Exclude<EditCategory, 'All'>;
  duration: string;
  year: string;
  thumbnail: string;
  videoObjectUrl?: string;
  status: SubmissionStatus;
  createdAt: string;
  isFeatured?: boolean;
}

export interface WorldCity {
  id: string;
  city: string;
  country: string;
  timeZone: string;
  isPrimary?: boolean;
  accent: string;
}

export interface LocalProfile {
  signedIn: boolean;
  isAdminPreview: boolean;
  displayName: string;
  username: string;
  bio: string;
  email: string;
  avatarUrl: string;
}
