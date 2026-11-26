# North Star — Behavioral Habit & 16-Month Brain Rewiring Tracker

A cross-platform **Flutter (Android & iOS)** mobile application built for privacy-first behavioral habit recovery.

## Core Design & Privacy Guarantees
- **100% Local Encrypted Storage:** Uses **Drift (SQLite)** encrypted at rest with **SQLCipher** (`AES-256`). The random 32-byte encryption key is generated locally and stored exclusively in the OS hardware **Android Keystore / iOS Keychain** (`flutter_secure_storage`). Zero cloud sync, zero analytics SDKs, zero internet permissions.
- **Discreet Alias & Stealth Display:** Prompts users to pick a neutral codename (e.g., *North Star*, *Focus Path*) and warns if explicit habit names are entered. Includes biometric lock and automatic screen blur in the OS app switcher.
- **Behavioral-Only Scope Gate:** Onboarding explicitly confirms the app is for non-chemical behavioral habits where abrupt stopping does not cause physical withdrawal (excluding nicotine, alcohol, and other substances).
- **3-Color Vector UI + Thermal Health Maps:** Built on `#121619` (Deep Slate), `#F4F6F8` (Crisp Off-White), and `#2A9D8F` (Calm Sage), paired with a temperature heat-map spectrum (`#2B7FFF` -> `#2A9D8F` -> `#F4A261` -> `#E63946`) for the interactive Brain Health Map, Recovery Graph, and Vulnerability Time Windows.

## Quick Start

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Generate Drift database code (`app_database.g.dart`):**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. **Run on Android or iOS:**
   ```bash
   flutter run
   ```
4. **Run unit tests:**
   ```bash
   flutter test
   ```

## Platform Privacy Notes
- **Android (`android/app/src/main/AndroidManifest.xml`):** Do **not** add `android.permission.INTERNET`. Add `USE_BIOMETRIC` for fingerprint/face unlock and `FLAG_SECURE` on `MainActivity` to prevent OS task-switcher screenshots.
- **iOS (`ios/Runner/Info.plist`):** Add `NSFaceIDUsageDescription` for Face ID unlock. The app lifecycle observer in `lib/main.dart` automatically masks the viewport when entering `AppLifecycleState.inactive` or `paused`.
