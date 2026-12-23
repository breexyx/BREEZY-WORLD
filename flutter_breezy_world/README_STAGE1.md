# BREEZY WORLD — Flutter Stage 1 Starter Guide

Because this AI Studio workspace runs Node.js + Vite (no Flutter SDK, Dart, Java, or Android SDK are installed here), the Stage 1 Flutter project structure is saved in this folder ready for your computer.

## 1. Install Flutter & Android Tools Locally
1. Install **Java JDK 17** (Temurin / Adoptium).
2. Download and install **Android Studio** (includes the Android SDK & Emulator).
3. Download the **Flutter SDK** (stable channel) and add `flutter/bin` to your system `PATH`.
4. Open a terminal and run:
   ```bash
   flutter doctor
   ```
   Follow any prompts (for example: `flutter doctor --android-licenses`).

## 2. Create the Native Android Wrapper & Copy Stage 1
Run these commands in a folder on your computer:
```bash
flutter create breezy_world
cd breezy_world
```
Then copy the `pubspec.yaml` and `lib/` folder from `flutter_breezy_world/` into your new `breezy_world/` folder, and create `assets/logo/` for your original logo files (do not alter the logo artwork).

## 3. Run Stage 1
```bash
flutter pub get
flutter run
```

## Roadmap
- **Stage 1 (Done here):** Folder structure, theme system, glass panels, particle field, logo showcase wrapper, 6-tab navigation.
- **Stage 2:** Complete visual screens with sample edits and live world clocks.
- **Stage 3:** Firebase Authentication, Cloud Firestore, and video storage.
- **Stage 4:** Upload pipeline, moderation statuses, and protected admin role rules.
- **Stage 5:** Full device testing and release Android APK build (`flutter build apk --release`).
