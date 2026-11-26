# Rewire Brain — Behavioral Habit & 16-Month Brain Rewiring Tracker

A modern, privacy-first **Flutter (Android & iOS)** mobile application designed to guide individuals through neuroplastic recovery and habit freedom.

Built around proven neuroplasticity timelines, **Rewire Brain** helps users track clean streaks, map brain health milestones across a 16-month rewiring curve, detect behavioral triggers, and overcome in-the-moment urges through guided physical regulation.

---

## Key Features

- **Illustrated Splash & Onboarding Flow:** A warm, empowering 3-stage illustrated introduction establishing hope, solidarity, and the biological truth of neuroplasticity.
- **Step-by-Step Check-in Wizard:** A simplified, distraction-free logging process asking one question at a time (urge resistance, intensity scale, thought patterns, preceding activities, and time-of-day context).
- **Brain Health Map & Milestones:** Visualizes recovery through a thermal neuroplasticity spectrum tracking neurotransmitter stabilization across 5 progressive recovery phases (Acute Withdrawal to Lifelong Freedom).
- **Behavioral Pattern Analytics:** Automatic pattern recognition mapping vulnerable time windows, preceding trigger activities, and protective anchors (such as spiritual reading and meditation/prayer).
- **Emergency SOS Grounding:** A real-time paced breathing exercise (inhale, hold, exhale) designed to downregulate the autonomic nervous system when intense urges strike.
- **Stealth & Discretion:** Custom alias codenames, biometric lock integration (Fingerprint / Face ID), and automatic viewport blurring in the OS task switcher to safeguard personal privacy.

---

## Core Privacy & Security Guarantees

- **100% Local Encrypted Database:** Powered by **Drift (SQLite)** encrypted at rest using **SQLCipher** with `AES-256`.
- **Hardware-Backed Keystore:** The random 32-byte encryption key is generated locally on first launch and sealed inside the **Android Keystore / iOS Keychain** via `flutter_secure_storage`.
- **Zero Network Exposure:** No network permissions requested in `AndroidManifest.xml`. Zero analytics SDKs, zero telemetry, zero third-party cloud services. Your recovery data never leaves your device.
- **Behavioral Scope Gate:** Explicitly designed for non-chemical behavioral addictions where sudden cessation is safe and neuroplastic recovery is the primary mechanism.

---

## Design System

The application adheres to a clean, high-contrast, distraction-free aesthetic:
- **Core Palette:** `#121619` (Deep Slate Canvas), `#F4F6F8` (Crisp Off-White Ink), and `#2A9D8F` (Calm Sage Accent).
- **Thermal Spectrum:** `#2B7FFF` (Cool / Stable), `#2A9D8F` (Calm), `#F4A261` (Warm / High Urge), and `#E63946` (Hot / Trigger Zone).
- **Vector Icons:** Fully built with standardized, crisp Material vector iconography for a polished, professional look.

---

## Quick Start

### Prerequisites
- Flutter SDK (>= 3.4.0 < 4.0.0)
- Android SDK (API 34+) or Xcode (iOS 15+)

### Installation

1. **Clone the repository:**
   ```bash
   git clone git@github.com:Girum-Birhanu/rewire-brain.git
   cd rewire-brain
   ```

2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

3. **Generate local database code:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the application:**
   ```bash
   flutter run
   ```

5. **Run test suite:**
   ```bash
   flutter test
   ```

---

## Architecture

```text
lib/
├── core/
│   ├── privacy/           # Alias codename guard & validation
│   ├── security/          # SQLCipher key generation & Keystore manager
│   └── theme/             # Vector palette & thermal heat-map theme
├── data/
│   └── local/             # Drift encrypted tables, DAOs & migrations
├── domain/
│   └── models/            # 16-month rewiring phases & analytics models
└── presentation/
    ├── providers/         # Riverpod state management & repositories
    ├── screens/           # Dashboard, Logger Wizard, Patterns, SOS, Splash
    └── widgets/           # Brain Health Map, Recovery Graph, Thermal Indicators
```

---

## Platform Specifics

- **Android:** Includes `USE_BIOMETRIC` permission and enforces local window protection against task-switcher screenshots.
- **iOS:** Configured with `NSFaceIDUsageDescription`. App lifecycle observers automatically mask the viewport when the application enters inactive or background states.
