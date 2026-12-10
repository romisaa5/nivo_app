<div align="center">

<img src="docs/assets/nvio_banner.png" alt="NVIO — Your Calm Focus & Self-Growth Companion" width="840" />

<h1>NVIO</h1>
<p><strong>Your Calm Focus &amp; Self-Growth Companion · رفيقك الهادئ للتركيز والنمو الشخصي</strong></p>
<p><em>Understand your daily rhythm, run distraction-free study sessions, plan realistically, and reflect without guilt.</em></p>

<p>
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=flat&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-%5E3.13.5-0175C2?style=flat&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-6552DD?style=flat" alt="BLoC Cubit" />
  <img src="https://img.shields.io/badge/Firebase-Auth%20%26%20Firestore-FF9800?style=flat&logo=firebase&logoColor=white" alt="Firebase" />
  <img src="https://img.shields.io/badge/ML%20API-FastAPI-009688?style=flat&logo=fastapi&logoColor=white" alt="FastAPI" />
  <img src="https://img.shields.io/badge/Theme-Dark%20%26%20Light-334155?style=flat" alt="Dual Theme" />
  <img src="https://img.shields.io/badge/L10n-AR%20(RTL)%20%E2%80%A2%20EN%20(LTR)-8B5CF6?style=flat" alt="Localization" />
</p>

<p>
  <a href="#-why-nvio">Overview</a> &nbsp;·&nbsp;
  <a href="#-app-showcase">Screenshots</a> &nbsp;·&nbsp;
  <a href="#-key-features">Features</a> &nbsp;·&nbsp;
  <a href="#-architecture">Architecture</a> &nbsp;·&nbsp;
  <a href="#-tech-stack">Tech Stack</a> &nbsp;·&nbsp;
  <a href="#-getting-started">Getting Started</a> &nbsp;·&nbsp;
  <a href="#-api--firebase-setup">API &amp; Security</a>
</p>

<img src="docs/assets/nvio_divider.svg" alt="NVIO Divider" width="760" />

</div>

---

## 🌱 Why NVIO?

Most productivity apps overwhelm learners with overdue red badges and rigid schedules. **NVIO** takes a calmer, evidence-led approach:

- **Listen First, Schedule Less** — **Nevo** (`نيفو`) listens before turning thoughts into tasks, and never edits your plan without an explicit approval card first.
- **Numbers With Human Context** — Experimental productivity estimates from FastAPI (`POST /predict`) sit beside your mood, energy, mental load, sleep, and phone habits so predictions explain *why*.
- **Bilingual & Dual-Theme Native** — Crafted in **Arabic (RTL)** by default with instant **English (LTR)** switching and seamless **Dark & Light** theming across every widget, chart, and sheet.

---

## 📱 App Showcase

### First Impression & Daily Rhythm

| Onboarding · Welcome | Home Dashboard (AR · Dark) | Daily Check-in (Focus 1–5) |
| :---: | :---: | :---: |
| <img src="docs/screenshots/01_onboarding.png" alt="NVIO Onboarding Welcome" width="215" /> | <img src="docs/screenshots/03_home.png" alt="NVIO Home Dashboard" width="215" /> | <img src="docs/screenshots/03_home_checkin.png" alt="NVIO Daily Check-in" width="215" /> |

### Deep Focus, Nevo Companion & Insights

| Active Focus Timer | Nevo Chat & NLU Proposal | Personal Analytics (24 Sessions) |
| :---: | :---: | :---: |
| <img src="docs/screenshots/04_focus_timer.png" alt="NVIO Active Focus Timer" width="215" /> | <img src="docs/screenshots/05_nevo_chat.png" alt="NVIO Nevo NLU Chat" width="215" /> | <img src="docs/screenshots/06_analytics.png" alt="NVIO Personal Analytics" width="215" /> |

### Growth, Calm Planning & Light Mode (LTR)

| My Growth | Calm Planner | Light Theme · English (LTR) |
| :---: | :---: | :---: |
| <img src="docs/screenshots/06_growth.png" alt="NVIO My Growth" width="215" /> | <img src="docs/screenshots/07_planner.png" alt="NVIO Calm Planner" width="215" /> | <img src="docs/screenshots/08_light_ltr_theme.png" alt="NVIO Light Mode English LTR" width="215" /> |

<details>
<summary><strong>📸 Explore More Screens (Onboarding Steps, Auth, Recommendations & Library)</strong></summary>

<br />

| Onboarding · Story | Onboarding · Life Areas | Nevo Starter Prompts |
| :---: | :---: | :---: |
| <img src="docs/screenshots/01b_onboarding_story.png" alt="NVIO Onboarding Story" width="215" /> | <img src="docs/screenshots/01c_onboarding_areas.png" alt="NVIO Onboarding Life Areas" width="215" /> | <img src="docs/screenshots/05_nevo_empty.png" alt="NVIO Nevo Starter Prompts" width="215" /> |

<br />

| Sign In | Create Account |
| :---: | :---: |
| <img src="docs/screenshots/02b_login.png" alt="NVIO Sign In Screen" width="235" /> | <img src="docs/screenshots/02_auth.png" alt="NVIO Create Account Screen" width="235" /> |

<br />

| Tailored Recommendations | My Library |
| :---: | :---: |
| <img src="docs/screenshots/06b_recommendations.png" alt="NVIO Recommendations" width="235" /> | <img src="docs/screenshots/07_library.png" alt="NVIO Personal Library" width="235" /> |

</details>

---

## ✨ Key Features

Every module lives cleanly under [`lib/features/`](lib/features/) following Feature-First Clean Architecture:

| Module | Highlights | Persistence & Logic |
| :--- | :--- | :--- |
| **Onboarding**<br>`onboarding` | 3-step calm welcome with floating Nevo mascot, story cards, and **7 Life Areas** + up to **2 Priorities**. | `OnboardingCubit` forwards selections (defaulting to `well`, `learn`) into registration & Firestore. |
| **Authentication**<br>`authentication` | Branded Sign In & Create Account screens, localized validation, password toggle, and session restore. | `FirebaseAuth`, `FlutterSecureStorage`, and automatic `users/{uid}` Firestore bootstrap. |
| **Home & Check-in**<br>`home` | Streak banner, **Mood / Energy / Mental Load**, Today Overview, weekly bar chart, and **Daily Check-in** (`Stress` & `Focus 1–5`). | `HomeRemoteDataSource` calls FastAPI `POST /predict` via `Dio`; metrics sync to `daily_checkins/{yyyy-MM-dd}`. |
| **Focus Sessions**<br>`focus_sessions` | Setup → Animated countdown ring (`1x` / `60x` demo + Nevo cheers) → Emoji reflection → Summary → History. | `FocusSessionCubit` + `FocusSessionsRepo` persist completed and abandoned records to `users/{uid}/sessions`. |
| **Nevo Companion**<br>`nevo_chat` | Minimal canvas, 6 conversation modes, typing indicator dots, and interactive **NLU Proposal Cards**. | Rule-based NLU parser commits approved tasks & priorities directly to Planner and Growth in Firestore. |
| **My Growth**<br>`growth` | Track the **7 Life Areas**, star up to 2 priorities, log micro-steps, 7-day mood bars, and personal reflections. | Backed by `users/{uid}`, `area_completions`, `reflections`, and `daily_checkins`. |
| **Calm Planner**<br>`planner` | Realistic daily capacity (`1–4h`), empathetic **Lighten Plan** banner on high stress, Today/Upcoming tasks, and Deadlines. | `PlannerCubit` syncs `availableHours`, `plan_tasks`, and `deadlines` with Cloud Firestore. |
| **My Library**<br>`library` | Save books, videos, courses, or notes without guilt; filter by status, area, or `#tag`; undo deletions. | `LibraryCubit` backed by `users/{uid}/library/{itemId}`. |
| **Analytics & Recs**<br>`analytics` · `recommendations` | Unlocks at **≥ 20 sessions**: Trend curve, Time-of-Day, Duration buckets, **Pearson `r` correlations**, and explainable recommendations. | `AnalyticsCalculator` runs on real sessions; `RecommendationsRepo` syncs interests & feedback. |
| **Profile & Settings**<br>`profile_settings` | Live **Dark / Light** switching via `context.customAppColors`, instant **AR (RTL) / EN (LTR)** toggle, Demo Reset, and Logout. | Cached locally in `SharedPreferences` and synced with `users/{uid}` in Cloud Firestore. |

---

## 🎨 UI/UX & Motion Highlights

- **Semantic Dual-Theme System:** Surfaces, borders, gradients, and speech bubbles resolve dynamically via [`NvioPalette`](lib/core/theme/nvio_palette.dart) and `context.customAppColors` ([`CustomAppColors`](lib/core/theme/app_colors/custom_app_colors.dart)).
- **Directional RTL & LTR Support:** `EdgeInsetsDirectional`, `AlignmentDirectional`, `BorderRadiusDirectional`, `Cairo` typography, and `intl_utils` ARB dictionaries ([`intl_ar.arb`](lib/l10n/intl_ar.arb) / [`intl_en.arb`](lib/l10n/intl_en.arb)).
- **Spring Micro-Interactions:** `BouncyTap` press compression, morphing 6-tab `NvioBottomNavBar`, idle-hovering `FloatingMascot`, `StaggeredSpringEntrance` (`flutter_animate`), and custom-painted rings & trend curves honoring `MediaQuery.disableAnimationsOf(context)`.

---

## 🏗 Architecture

```mermaid
flowchart LR
    UI["Presentation Layer\nViews & Modular Widgets"] -->|"Calls & Events"| Cubit["State Layer\nBLoC / Cubit"]
    Cubit -->|"Domain Flows"| Repo["Repository Layer\nFeature Repos"]

    Repo -->|"POST /predict · GET /health\nApiResult<T> + ApiErrorHandler"| Dio["FastAPI Service\nDio + PrettyDioLogger"]
    Repo -->|"User-Scoped Docs\nusers/{uid}/..."| FS["Firebase Auth &\nCloud Firestore"]
    Repo -.->|"Instant Startup Cache"| Local["SharedPreferences &\nFlutterSecureStorage"]
```

<details>
<summary><strong>📂 Explore Real <code>lib/</code> Directory Structure</strong></summary>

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
| **Localization & Fonts** | `intl ^0.20.3` · `intl_utils ^2.8.17` · Custom `Cairo` Font Family |
| **UI, SVG & Motion** | `flutter_animate ^4.5.2` · `animate_do ^5.1.0` · `lottie ^3.8.2` · `flutter_screenutil ^5.9.3` · `flutter_svg ^2.5.1` · `dropdown_button2 ^4.0.0` · `url_launcher ^6.3.3` |

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** (`Dart ^3.13.5` compatible)
- **Firebase CLI** & **FlutterFire CLI** (optional, if connecting your own Firebase project)

### 1. Clone & Install

```bash
git clone https://github.com/romisaa5/nivo_app.git
cd nivo_app
flutter pub get
```

### 2. Regenerate Localization *(after editing `.arb` files)*

```bash
dart run intl_utils:generate
```

### 3. Run the App

Pass your FastAPI key at build/run time via `--dart-define`:

```bash
flutter run --dart-define=FOCUS_API_KEY=your_api_key_here
```

### 4. Build Release APK

```bash
flutter build apk --release --dart-define=FOCUS_API_KEY=your_api_key_here
flutter build apk --split-per-abi --dart-define=FOCUS_API_KEY=your_api_key_here
```

---

## 🔐 API & Firebase Setup

### FastAPI Prediction Service

Configured in [`ApiConstants`](lib/core/networking/api_constants.dart) & [`DioFactory`](lib/core/networking/dio_factory.dart):

- **Endpoints:** `GET /health` · `POST /predict`
- **Header:** `X-API-Key` read from `String.fromEnvironment('FOCUS_API_KEY')`
- **Logging:** `PrettyDioLogger` active in `kDebugMode` only

### Firebase & Firestore Rules

1. Enable **Email/Password** in **Firebase Console → Authentication → Sign-in method**.
2. Connect with `flutterfire configure` (`lib/firebase_options.dart` & `android/app/google-services.json`, `applicationId: com.example.nivo`).
3. Apply user-scoped Cloud Firestore Security Rules:

<details>
<summary><strong>🛡️ Cloud Firestore Security Rules (Click to Expand)</strong></summary>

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

<p>Built with care using Flutter, BLoC/Cubit, FastAPI, and Firebase.</p>

<p>
  <a href="https://github.com/romisaa5/nivo_app">
    <img src="https://img.shields.io/badge/GitHub-nivo__app-181717?style=flat&logo=github" alt="GitHub Repository" />
  </a>
  <a href="https://github.com/romisaa5">
    <img src="https://img.shields.io/badge/Developer-%40romisaa5-6552DD?style=flat&logo=github" alt="Developer Profile" />
  </a>
</p>

<p><em>"أنت بس حدد المهمة والمدة، وأنا هسكت طول الجلسة." — <strong>Nevo</strong> 🤖💜</em></p>

</div>
