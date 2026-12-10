<div align="center">

<img src="docs/assets/nvio_banner.png" alt="NVIO Banner" width="100%" style="border-radius: 16px;" />

<br /><br />

# NVIO — Your Calm Focus & Self-Growth Companion
### رفيقك الهادئ للتركيز والنمو الشخصي

*Understand your daily rhythm, run distraction-free study sessions, plan realistically, and reflect without guilt.*

<br />

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.13.5-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/State-BLoC%20%2F%20Cubit%209.1-6552DD?style=for-the-badge)
![Firebase Auth](https://img.shields.io/badge/Firebase-Auth-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Cloud Firestore](https://img.shields.io/badge/Cloud-Firestore-FF6F00?style=for-the-badge&logo=firebase&logoColor=white)
![FastAPI](https://img.shields.io/badge/ML%20API-FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Theme](https://img.shields.io/badge/Theme-Dark%20%26%20Light-153251?style=for-the-badge)
![Localization](https://img.shields.io/badge/L10n-AR%20(RTL)%20%E2%80%A2%20EN%20(LTR)-8B5CF6?style=for-the-badge)

<br />

[Overview](#-why-nvio) · [Features](#-key-features) · [UI & Motion](#-uiux--motion-highlights) · [Architecture](#-architecture--folder-structure) · [Tech Stack](#-tech-stack) · [Screenshots](#-screenshots-showcase) · [Getting Started](#-getting-started) · [API & Security](#-api--firebase-setup)

<br />

<img src="docs/assets/nvio_divider.svg" alt="NVIO Divider" width="100%" />

</div>

---

## 🌱 Why NVIO?

Most productivity apps treat learners like machines — piling overdue red badges, rigid streaks, and overwhelming task walls.

**NVIO** takes a calmer, evidence-led approach:

- **Listen First, Schedule Less:** **Nevo** (`نيفو`) listens before turning thoughts into tasks, and never edits your plan without showing an explicit approval card first.
- **Numbers + Human Context:** Experimental productivity estimates from the FastAPI model (`POST /predict`) sit alongside your mood, energy, mental load, sleep, and phone proximity — so predictions explain *why*, not just *how much*.
- **Built for Bilingual Daily Flow:** Native **Arabic (RTL)** default with instant **English (LTR)** switching and seamless **Dark / Light** theming across every widget, chart, and sheet.

---

## ✨ Key Features

Every module lives cleanly under [`lib/features/`](lib/features/) following Feature-First Clean Architecture:

| Module | What It Does | Persistence & Logic |
| :--- | :--- | :--- |
| **3-Step Calm Onboarding**<br>`onboarding` | Welcome with floating Nevo mascot, transparent story steps, and optional selection of **7 Life Areas** + up to **2 Priorities**. | `OnboardingCubit` forwards chosen areas/priorities (defaulting to `well`, `learn`) into registration & Firestore `users/{uid}`. |
| **Authentication & Session Sync**<br>`authentication` | Branded Create Account & Sign In screens with localized Firebase validation, password visibility toggle, and session restoration. | `FirebaseAuth`, `FlutterSecureStorage` token refresh, and automatic `users/{uid}` Firestore document bootstrap. |
| **Home Dashboard & Daily Check-in**<br>`home` | Greeting & streak pill, interactive **Mood / Energy / Mental Load**, Today Overview, featured recommendation, weekly study bar chart, and **Daily Check-in** (`Sleep`, `Planned Study`, `Phone Usage`, `Stress 1–5`, `Focus 1–5`). | `HomeRemoteDataSource` calls FastAPI `POST /predict` via `Dio`; metrics & check-ins persist to `users/{uid}/daily_checkins/{yyyy-MM-dd}`. |
| **Focus Sessions & History**<br>`focus_sessions` | 5-screen flow: Pre-session setup → Animated countdown ring (`1x` / `60x` demo speed + tappable Nevo cheers) → Post-session reflection with Emoji Focus Picker (`😫`→`🔥`) → Before/After summary → Full history. | `FocusSessionCubit` + `FocusSessionsRepo` persist completed and abandoned records to `users/{uid}/sessions/{sessionId}`. |
| **Nevo Companion Chat**<br>`nevo_chat` | Minimal header, 6 conversational modes (`Auto`, `Listen`, `Reflect`, `Guide`, `Organize`, `Resources`), typing indicator dots, and interactive **NLU Proposal Cards**. | Rule-based NLU parser reads live today tasks & priorities; tapping **Execute** commits directly to Planner & Growth in Firestore. |
| **My Growth (`رحلتي`)**<br>`growth` | Track the **7 Life Areas**, star up to 2 priorities via modal sheet, log micro-step completions, view 7-day mood trends, and keep personal reflection notes. | Persisted across `users/{uid}`, `area_completions`, `reflections`, and 7-day `daily_checkins`. |
| **Calm Planner (`المخطط`)**<br>`planner` | Realistic daily capacity selector (`1–4h`) with live progress bar, empathetic **Lighten Plan** banner on high stress/overload, Today/Upcoming tasks, and Deadlines countdowns. | `PlannerCubit` syncs `availableHours`, `plan_tasks`, and `deadlines` in Firestore. |
| **My Library (`مكتبتي`)**<br>`library` | Save books, articles, videos, courses, tools, or notes without pressure; filter by status, life area, or `#tag`, cycle exploration status (`0`/`1`/`2`), and undo deletions. | `LibraryCubit` backed by `users/{uid}/library/{itemId}`. |
| **Personal Analytics & Recommendations**<br>`analytics` · `recommendations` | Unlocked at **≥ 20 completed sessions**: Focus Trend & Moving Average, Time-of-Day breakdown (`<5` low-sample dimming), Planned vs. Actual adherence, Duration buckets, and **Pearson `r` correlation** comparisons + explainable match-ranked recommendations. | `AnalyticsCalculator` computes real statistics from Firestore sessions; `RecommendationsRepo` saves `interests`, `level`, and `feedbackMap`. |
| **Profile & Settings**<br>`profile_settings` | User stats hero card, profile name editor, instant **Dark / Light** theme switcher, live **AR (RTL) / EN (LTR)** locale toggle, Demo Reset, and clean Logout. | Instant local startup via `SharedPreferences` synced with `users/{uid}` in Cloud Firestore. |

---

## 🎨 UI/UX & Motion Highlights

- **Semantic Dual-Theme System:** All surfaces, borders, gradients, status fills, and speech bubbles resolve dynamically through [`NvioPalette`](lib/core/theme/nvio_palette.dart) and `context.customAppColors` ([`CustomAppColors`](lib/core/theme/app_colors/custom_app_colors.dart)) wrapping `DarkAppColors` (`#0B1928` navy + `#6552DD` / `#A885F8` violet) and `LightAppColors`.
- **Full Directional Support (RTL & LTR):** Consistent use of `EdgeInsetsDirectional`, `AlignmentDirectional`, `BorderRadiusDirectional`, localized `Cairo` typography, and `intl_utils` ARB dictionaries ([`intl_ar.arb`](lib/l10n/intl_ar.arb) / [`intl_en.arb`](lib/l10n/intl_en.arb)).
- **Tactile Spring Micro-Interactions:**
  - `BouncyTap`: spring-physics press compression (`0.94 → 1.03 → 1.0`) with `HapticFeedback.selectionClick()`.
  - `NvioBottomNavBar`: 6-tab navigation bar with a sliding morphing pill (`Curves.easeOutBack`) and elastic icon hop.
  - `FloatingMascot`: continuous sine-wave idle hover plus squash-and-stretch hop on tap or reaction updates.
  - `StaggeredSpringEntrance` & Custom Painters: staggered card entrances via `flutter_animate`, animated SVG-style `AnimatedProgressRing`, 7-day/8-week bar charts, and progressive moving-average curves — all honoring `MediaQuery.disableAnimationsOf(context)`.

---

## 🏗 Architecture & Folder Structure

NVIO follows **Feature-First Clean Architecture** with `GetIt` dependency injection and reactive `Cubit` state management:

```mermaid
flowchart LR
    UI["Presentation Layer\nViews & Modular Widgets"] -->|"Events / Calls"| Cubit["State Layer\nBLoC / Cubit"]
    Cubit -->|"Domain Flows"| Repo["Repository Layer\nFeature Repos"]

    Repo -->|"POST /predict · GET /health\nApiResult<T> + ApiErrorHandler"| Dio["FastAPI Service\nDio + PrettyDioLogger"]
    Repo -->|"User-Scoped Reads/Writes\nusers/{uid}/..."| FS["Firebase Auth &\nCloud Firestore"]
    Repo -.->|"Instant Startup Cache"| Local["SharedPreferences &\nFlutterSecureStorage"]
```

<details>
<summary><b>📂 Explore Real <code>lib/</code> Directory Structure</b></summary>

```text
lib/
├── core/
│   ├── common/          # Shared screens & base widgets
│   ├── constants/       # App-wide constants
│   ├── di/              # GetIt service locator (service_locator.dart)
│   ├── firebase/        # FirestoreService, FirestorePaths, debug FirestoreLogger
│   ├── helpers/         # AppBlocObserver, AppSnackBar, AppValidators, storage helpers
│   ├── networking/      # ApiConstants, ApiResult, ApiErrorHandler, DioFactory
│   ├── routing/         # GoRouter (AppRouter, Routes, NvioSubRoutes)
│   ├── services/        # Core services
│   ├── theme/           # CustomAppColors, Dark/Light palettes, NvioPalette, ThemeCubit, Cairo styles
│   ├── utils/           # AppImages, SharedPrefKeys
│   └── widgets/         # BouncyTap, FloatingMascot, NevoMascotBubble, NvioCard, NvioChip, etc.
├── features/
│   ├── analytics/       # AnalyticsCalculator (Pearson r, trend, time, duration) & charts
│   ├── authentication/  # FirebaseAuthService, AuthRepositoryImpl, AuthCubit, Login & Create Account
│   ├── focus_sessions/  # Setup, Active Timer, Post-Session Reflection, Summary, History
│   ├── growth/          # 7 Life Areas, priority capping, mood trend, reflections
│   ├── home/            # HomeDashboardMetrics, FastAPI prediction check-in, weekly stats
│   ├── library/         # Saved resources CRUD, status cycling, tag/area filtering
│   ├── main_shell/      # 6-tab shell, SafeArea container, NvioBottomNavBar, confirm sheets
│   ├── nevo_chat/       # Minimal chat canvas, 6 modes, rule-based NLU proposal execution
│   ├── onboarding/      # 3-step Cubit flow forwarding Life Areas & Priorities to registration
│   ├── planner/         # Capacity tracking, lighten-plan banner, tasks & deadlines
│   ├── profile_settings/# Live Theme & AR/EN switching + cloud profile sync
│   └── recommendations/ # Explainable ranked recommendations + cloud preferences
├── generated/           # intl_utils generated S localization delegates
├── l10n/                # intl_ar.arb & intl_en.arb localization sources
├── firebase_options.dart
├── main.dart
└── my_app.dart
```

</details>

---

## 🧰 Tech Stack

| Category | Packages & Tools (`pubspec.yaml`) |
| :--- | :--- |
| **Framework & SDK** | `Flutter` · `Dart ^3.13.5` |
| **State Management & DI** | `flutter_bloc ^9.1.2` · `get_it ^9.3.0` |
| **Networking & Connectivity** | `dio ^5.11.1` · `pretty_dio_logger ^1.4.0` · `connectivity_plus ^7.3.2` |
| **Backend & Persistence** | `firebase_core ^5.2.0` · `firebase_auth ^7.1.0` · `cloud_firestore ^7.2.0` |
| **Local & Secure Storage** | `flutter_secure_storage ^11.2.0` · `shared_preferences ^2.5.6` |
| **Navigation** | `go_router ^18.1.4` |
| **Localization & Typography** | `intl ^0.20.3` · `intl_utils ^2.8.17` · Custom `Cairo` Font Family |
| **UI, SVG & Motion** | `flutter_animate ^4.5.2` · `animate_do ^5.1.0` · `lottie ^3.8.2` · `flutter_screenutil ^5.9.3` · `flutter_svg ^2.5.1` · `dropdown_button2 ^4.0.0` · `url_launcher ^6.3.3` |

---

## 📱 Screenshots Showcase

Real screenshots captured from the NVIO Flutter application across **Arabic (RTL) Dark Mode**, **English (LTR) Light Mode**, **Onboarding**, **Firebase Auth**, **FastAPI Check-in**, **Focus Sessions**, **Nevo NLU Chat**, **Growth**, **Analytics**, **Planner**, and **Library**:

<table>
  <tr>
    <th align="center">Onboarding · Welcome</th>
    <th align="center">Onboarding · Areas &amp; Priorities</th>
    <th align="center">Sign In</th>
    <th align="center">Create Account</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/01_onboarding.png" alt="NVIO Onboarding Welcome" width="210" /></td>
    <td align="center"><img src="docs/screenshots/01c_onboarding_areas.png" alt="NVIO Onboarding Life Areas & Priorities" width="210" /></td>
    <td align="center"><img src="docs/screenshots/02b_login.png" alt="NVIO Login Screen" width="210" /></td>
    <td align="center"><img src="docs/screenshots/02_auth.png" alt="NVIO Create Account Screen" width="210" /></td>
  </tr>
  <tr>
    <th align="center">Home Dashboard (AR · Dark)</th>
    <th align="center">Daily Check-in (Sleep, Stress &amp; Focus)</th>
    <th align="center">Active Focus Timer (60x Demo)</th>
    <th align="center">Nevo Chat &amp; NLU Proposal</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/03_home.png" alt="NVIO Home Dashboard" width="210" /></td>
    <td align="center"><img src="docs/screenshots/03_home_checkin.png" alt="NVIO Daily Check-in" width="210" /></td>
    <td align="center"><img src="docs/screenshots/04_focus_timer.png" alt="NVIO Active Focus Timer" width="210" /></td>
    <td align="center"><img src="docs/screenshots/05_nevo_chat.png" alt="NVIO Nevo NLU Chat" width="210" /></td>
  </tr>
  <tr>
    <th align="center">My Growth (رحلتي)</th>
    <th align="center">Personal Analytics (24 Sessions)</th>
    <th align="center">Tailored Recommendations</th>
    <th align="center">Calm Planner (المخطط)</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/06_growth.png" alt="NVIO My Growth" width="210" /></td>
    <td align="center"><img src="docs/screenshots/06_analytics.png" alt="NVIO Personal Analytics" width="210" /></td>
    <td align="center"><img src="docs/screenshots/06b_recommendations.png" alt="NVIO Recommendations" width="210" /></td>
    <td align="center"><img src="docs/screenshots/07_planner.png" alt="NVIO Planner" width="210" /></td>
  </tr>
  <tr>
    <th align="center">Onboarding · How We Work</th>
    <th align="center">Nevo Minimal Starter Prompts</th>
    <th align="center">My Library (مكتبتي)</th>
    <th align="center">Light Theme · English (LTR)</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/01b_onboarding_story.png" alt="NVIO Onboarding Story" width="210" /></td>
    <td align="center"><img src="docs/screenshots/05_nevo_empty.png" alt="NVIO Minimal Nevo Empty State" width="210" /></td>
    <td align="center"><img src="docs/screenshots/07_library.png" alt="NVIO My Library" width="210" /></td>
    <td align="center"><img src="docs/screenshots/08_light_ltr_theme.png" alt="NVIO Light Mode English LTR" width="210" /></td>
  </tr>
</table>

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** (`Dart ^3.13.5` compatible)
- **Firebase CLI** & **FlutterFire CLI** (if reconnecting your own Firebase project)

### 1. Clone & Install Dependencies

```bash
git clone https://github.com/romisaa5/nivo_app.git
cd nivo_app
flutter pub get
```

### 2. Regenerate Localization (if editing `.arb` files)

```bash
dart run intl_utils:generate
```

### 3. Run the App

Pass your FastAPI key securely at build/run time using `--dart-define` (never hardcode production keys into source control):

```bash
flutter run --dart-define=FOCUS_API_KEY=your_api_key_here
```

### 4. Build Release APK

```bash
# Universal release APK
flutter build apk --release --dart-define=FOCUS_API_KEY=your_api_key_here

# ABI-split APKs for smaller downloads
flutter build apk --split-per-abi --dart-define=FOCUS_API_KEY=your_api_key_here
```

---

## 🔐 API & Firebase Setup

### FastAPI Prediction Service

Configured in [`ApiConstants`](lib/core/networking/api_constants.dart) & [`DioFactory`](lib/core/networking/dio_factory.dart):

- **Endpoints:** `GET /health` · `POST /predict`
- **Header:** `X-API-Key` read from `String.fromEnvironment('FOCUS_API_KEY')`
- **Logging:** `PrettyDioLogger` enabled strictly in `kDebugMode`

### Firebase Project Setup

1. Ensure **Email/Password** sign-in is enabled in **Firebase Console → Authentication → Sign-in method**.
2. Connect your Firebase project via `flutterfire configure` to populate `lib/firebase_options.dart` and `android/app/google-services.json` (Android `applicationId`: `com.example.nivo`).
3. Apply user-scoped Cloud Firestore Security Rules:

<details>
<summary><b>🛡️ Cloud Firestore Security Rules (Click to Expand)</b></summary>

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;

      match /{document=**} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }

    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

</details>

---

<div align="center">

## 🤝 Author & License

Built with care using Flutter, BLoC/Cubit, FastAPI, and Firebase.

[![GitHub Repository](https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github)](https://github.com/romisaa5/nivo_app)
[![GitHub Profile](https://img.shields.io/badge/Developer-%40romisaa5-6552DD?style=for-the-badge&logo=github)](https://github.com/romisaa5)

<br />

> *"أنت بس حدد المهمة والمدة، وأنا هسكت طول الجلسة."* — **Nevo** 🤖💜

</div>
