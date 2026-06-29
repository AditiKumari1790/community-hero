# Community Hero

**See It. Report It. Fix It.**

A production-ready Flutter Android application for civic issue reporting, community engagement, and AI-powered issue management.

## Features

- 📸 **Report Issues** — Camera, gallery, video, voice with AI auto-categorization
- 🗺️ **Interactive Map** — Category-colored markers, clustering, heatmap toggle
- 🤖 **AI Assistant** — Gemini-powered chatbot for civic queries
- 🏆 **Gamification** — XP, coins, badges, streaks, leaderboard
- 👥 **Community** — Forums, polls, volunteer groups
- 📊 **Impact Dashboard** — Charts, department performance, heatmap insights
- 🔐 **Multi-auth** — Google, Email, Phone OTP, Guest, Biometric stubs
- 🌙 **Dark Mode** — Full theme support with accessibility options
- 📴 **Offline Mode** — Sync queue stub for pending reports

## Tech Stack

| Layer | Technology |
|-------|------------|
| UI | Flutter, Material 3, Glassmorphism |
| State | Riverpod |
| Navigation | go_router |
| Backend | Firebase (Auth, Firestore, Storage, FCM, Functions) |
| Maps | Google Maps |
| AI | Gemini API + TFLite stubs |
| Charts | fl_chart |

## Project Structure

```
lib/
├── core/           # Theme, router, constants, DI
├── data/           # Models, repositories, datasources
├── domain/         # Entities, repository interfaces, use cases
├── presentation/   # Screens, widgets, providers
└── services/       # AI, auth, maps, notifications, storage
functions/          # Firebase Cloud Functions (Node.js)
docs/               # Architecture, API, schema, wireframes
assets/             # Lottie, images, fonts
```

## Getting Started

### Prerequisites

- Flutter SDK 3.7+
- Android SDK
- (Optional) Firebase project
- (Optional) Google Maps API key
- (Optional) Gemini API key

### Installation

```bash
cd C:\Users\aditi\Projects\community-hero

# If first time, regenerate platform files:
flutter create --org com.communityhero .

flutter pub get
flutter run
```

### With API Keys

```bash
flutter run --dart-define=GEMINI_API_KEY=your_gemini_key
```

Add to `android/local.properties`:
```properties
GOOGLE_MAPS_API_KEY=your_maps_key
```

### Firebase Setup

1. Create Firebase project
2. Add Android app (`com.communityhero.community_hero`)
3. Place `google-services.json` in `android/app/`
4. Run `flutterfire configure`
5. Deploy: `firebase deploy --only firestore:rules,storage,functions`

See [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md) for full guide.

## Screens

| # | Screen | Route |
|---|--------|-------|
| 1 | Splash | `/` |
| 2 | Onboarding | `/onboarding` |
| 3 | Login/Signup | `/login`, `/signup` |
| 4 | Home Dashboard | `/home` |
| 5 | Map | `/map` |
| 6 | Report Issue | `/report` |
| 7 | Issue Details | `/issue/:id` |
| 8 | Leaderboard | `/leaderboard` |
| 9 | Rewards | `/rewards` |
| 10 | Community | `/community` |
| 11 | Notifications | `/notifications` |
| 12 | Profile & Settings | `/profile`, `/settings` |
| 13 | Admin Dashboard | `/admin` |
| 14 | Volunteer Dashboard | `/volunteer` |
| 15 | AI Assistant | `/ai-assistant` |
| 16 | Impact Dashboard | `/impact` |

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Database Schema](docs/DATABASE_SCHEMA.md)
- [API Documentation](docs/API_DOCUMENTATION.md)
- [UI Design System](docs/UI_DESIGN.md)
- [Wireframes](docs/WIREFRAMES.md)
- [AI Architecture](docs/AI_ARCHITECTURE.md)
- [Deployment](docs/DEPLOYMENT.md)
- [Testing Strategy](docs/TESTING_STRATEGY.md)
- [Auth Flow](docs/AUTH_FLOW.md)

## Mock Mode

The app runs fully in mock mode without Firebase configuration. Mock data is provided via `MockData` class with realistic sample issues, users, and notifications.

## Color Palette

| Color | Hex |
|-------|-----|
| Primary | `#2E7D32` |
| Secondary | `#4CAF50` |
| Accent | `#00BCD4` |
| Warning | `#F57C00` |
| Danger | `#D32F2F` |
| Background | `#F8FAFC` |

## License

MIT
