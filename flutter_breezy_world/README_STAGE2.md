# BREEZY WORLD — Flutter Stage 2 Functional Implementation

Stage 2 preserves everything from Stage 1 (`BreezyColors`, `BreezyTheme`, `GlassPanel`, `PixelParticleField`, `LogoShowcase`, and the 6-tab navigation shell) while replacing placeholders with functional Flutter + Dart screens.

## What Works in Stage 2 (Local Client State)
- **Navigation:** Top bar (`BREEZY WORLD` + optional `Sign In` / user button) and 6-tab bottom `NavigationBar` (`Home | Edits | Upload | Clock | About | Profile`).
- **Home:** Untouched original logo showcase with animated light sweep, `Enter World` button navigating to Edits, `Clocks` shortcut, and Featured Edits cards opening the detail/playback sheet.
- **Edits:** Public video gallery (no login required), category filter chips (`All`, `Street Motion`, `Glitch Art`, `Graffiti`, `Cyberpunk`), video cards, and `showVideoDetailSheet` with real `video_player` playback (play/pause/scrubbing/disposal) for locally selected videos.
- **Upload:** Optional auth gate, real device video selection via `file_picker`, inline preview, title/category/description validation, simulated local upload progress bar, and local Pending/Approved/Rejected queue.
- **Clock:** Live ticking 12-hour AM/PM clocks using `timezone` (`Africa/Algiers` primary, `Europe/London`, `Europe/Paris`, `America/New_York`, `Asia/Tokyo`, `Asia/Dubai`) with automatic DST adjustment.
- **About:** Creative pillars and 5-stage roadmap.
- **Profile:** Optional visitor prompt OR signed-in profile editor, upload history, logout, and shortcut to the Admin Dashboard Preview.
- **Admin Dashboard Preview:** Protected toggleable moderation queue for previewing, approving, rejecting, or removing submissions.

## What Remains for Stage 3+
- Real Firebase Authentication, Google Sign-In, Cloud Firestore database, and Firebase Storage video hosting (all kept disabled until you approve setup).
- Server-enforced administrator role permissions via Firestore Security Rules.
- Bundling your original logo file in `assets/logo/` and passing `assetPath` into `LogoShowcase`.

## Environment & Build Note
Because Flutter, Dart, Java, and the Android SDK are not installed in this web container, run locally on your machine after creating your Flutter wrapper:
```bash
flutter pub get
flutter analyze
flutter run
```
