# Ai-Job-Hunter (Job Hunter v2.1.0)

**Ai-Job-Hunter** is a cross-platform Flutter mobile application (Android & iOS ready) designed with a **Liquid Glass** Material 3 UI for AI-powered job discovery, CV tailoring, and email draft generation.

> **Backend-managed AI:** Users never have to enter a Gemini API key, connect Gmail App Passwords, or configure external account credentials in the app. All AI engines (`Auto`, `Anthropic Claude`, `OpenAI GPT`, `Google Gemini`) are managed on the backend.

---

## Key Features (Phase 1)

- **Three Instant Liquid Glass Themes** (persisted via `shared_preferences`):
  - **Dark Glass (Default):** Deep Violet / Cosmic Indigo ambient gradient, frosted glass cards (`BackdropFilter` blur sigma 18), 1px specular borders.
  - **Light Glass:** Soft Lavender gradient with elevated frosted white cards and deep indigo typography.
  - **Blue Glass:** Deep Ocean Navy to Royal Blue gradient with sapphire frosted surfaces.
  - Instant cycle toggle (`Dark → Light → Blue`) in the top app bar.
- **Reusable Liquid Glass Component System (`lib/core/widgets/`):**
  - `GlassScaffold`, `GlassCard`, `GlassButton`, `GlassTextField`, `GlassChip`, `GlassSwitch`, `GlassBadge`, `GlassAppBar`, `GlassBottomNav`, `BriefcaseSparkleIcon`, and `GoogleLogoIcon`.
- **Clean Onboarding, Auth & Profile Setup Flow (Screens 01–08):**
  1. **Splash Screen** — Animated liquid glass logo, ambient glow, source icons, progress bar, `VERSION 2.1.0`.
  2. **Get Started Onboarding** — 3 swipeable pages (`01/03 Find jobs in more places`, `02/03 Tailor your CV to the role`, `03/03 Review and send with confidence`).
  3. **Login** — Email/Password (eye toggle), `Forgot Password?`, `Sign In`, Google & Apple frosted buttons.
  4. **Register** — Name, Email, Password, Confirm Password, Terms checkbox, social sign-in buttons.
  5. **Forgot Password / OTP** — Step 1/2 email reset and Step 2/2 6-digit interactive OTP verification with auto-focus.
  6. **Profile Setup** — Optional avatar upload, contact details, Country & Years of Experience dropdowns, and dashed frosted CV upload dropzone (`file_picker`).
  7. **Quick Start Guide** — Search coverage overview (`19 job sites`, `152 career pages`) and dynamic 3-step checklist.
  8. **CV Profile Preview** — Parsed CV summary, experience cards, skills chips, education, `Edit Profile`, `Replace CV`, and `Start Finding Jobs →`.
- **Workspace Shell (Ready for Phase 2):**
  - Persistent `GlassAppBar` (with `Auto-run` live indicator, theme switcher, and menu trigger) and floating `GlassBottomNav` (`Home`, `Filter`, `Jobs` badge `12`, `Activity` pulsing live dot, `Profile`).

---

## How It Works

1. **Launch & Theme Load:** `JobHunterApp` initializes Riverpod and restores the user's saved theme (`dark`, `light`, or `blue`) from `SharedPreferences`.
2. **Onboarding & Authentication:** Users move from the animated Splash Screen through the 3-page Get Started carousel into Sign In / Register (or Forgot Password + 6-digit OTP reset).
3. **Profile & CV Setup:** Users fill out their profile details and upload a CV (`.pdf`, `.docx`, `.txt`, `.md`, `.png`, `.jpg`, `.jpeg`, `.webp`) using `file_picker`.
4. **Quick Start & Parsed CV Preview:** The app tracks checklist progress (`Complete Profile`, `Upload CV`, `Find Jobs`) via Riverpod state and previews the parsed experience, skills, and education before entering the main workspace shell.

---

## Project Architecture

```text
aijobhunter/
├── assets/
│   ├── images/
│   ├── icons/
│   └── fonts/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── core/
│   │   ├── theme/          # AppThemeMode, AppThemeColors, AppTheme (Dark / Light / Blue)
│   │   ├── widgets/        # Reusable Liquid Glass UI components
│   │   ├── models/         # UserProfile & CvProfile data models
│   │   ├── state/          # Riverpod providers (theme & app state)
│   │   └── router/         # GoRouter routes & transitions
│   └── features/
│       ├── onboarding/     # Screens 01 & 02
│       ├── auth/           # Screens 03, 04 & 05
│       ├── profile/        # Screens 06, 07, 08 & Profile placeholder
│       ├── home/           # Workspace shell (GlassAppBar + GlassBottomNav)
│       ├── filter/         # Phase 2 placeholder
│       ├── jobs/           # Phase 2 placeholder
│       ├── activity/       # Phase 2 placeholder
│       └── settings/       # Phase 2 placeholder
└── test/
    └── widget_test.dart
```

---

## Tech Stack

- **Framework:** Flutter (Material 3, Dart)
- **State Management:** `flutter_riverpod`
- **Navigation:** `go_router`
- **Persistence:** `shared_preferences`
- **Typography:** `google_fonts` (Inter)
- **File Uploads:** `file_picker`

---

## Getting Started

```bash
# 1. Navigate to the Flutter project
cd aijobhunter

# 2. Install dependencies
flutter pub get

# 3. Run static analysis
flutter analyze --no-fatal-infos

# 4. Run widget tests
flutter test

# 5. Launch on an emulator or connected device
flutter run
```

---

## Roadmap

- **Phase 1 (Complete):** Liquid Glass theme system, reusable widget library, navigation shell, and Screens 01–08.
- **Phase 2 (Planned):** Home Dashboard (09), Filter Preferences (10), AI Engine Selector (11), Job Matches (12), Job Detail (13), Tailor Custom Job (14), CV/Cover/Email Preview (15), Activity, Profile, and Workspace Menu.
