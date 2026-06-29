# Deployment Guide

## Prerequisites

- Flutter SDK 3.7+
- Android Studio / SDK
- Firebase CLI
- Node.js 20+ (Cloud Functions)
- Google Cloud project with Maps API enabled

## Environment Variables

| Variable | Purpose |
|----------|---------|
| `GEMINI_API_KEY` | Google Gemini AI |
| `GOOGLE_MAPS_API_KEY` | Google Maps SDK |

### Android Maps Key

Add to `android/local.properties`:
```properties
GOOGLE_MAPS_API_KEY=your_maps_key
```

Or pass via gradle property.

## Firebase Setup

1. Create Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Add Android app with package `com.communityhero.community_hero`
3. Download `google-services.json` → `android/app/`
4. Run FlutterFire configure:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
5. Deploy rules and functions:
   ```bash
   firebase deploy --only firestore:rules,storage,functions
   ```

## Build & Run

```bash
cd C:\Users\aditi\Projects\community-hero
flutter pub get
flutter run --dart-define=GEMINI_API_KEY=your_key
```

## Release Build (Play Store)

```bash
flutter build appbundle --release \
  --dart-define=GEMINI_API_KEY=your_key
```

Output: `build/app/outputs/bundle/release/app-release.aab`

## Play Store Checklist

- [ ] App signing key configured
- [ ] Privacy policy URL
- [ ] Location/camera permission justifications
- [ ] Screenshots for all form factors
- [ ] Content rating questionnaire
- [ ] Firebase Crashlytics (recommended)

## CI/CD (Suggested)

```yaml
# GitHub Actions example
- run: flutter test
- run: flutter analyze
- run: flutter build appbundle --release
```

## Emulator Testing

```bash
firebase emulators:start
flutter run
```
