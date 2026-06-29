# Community Hero — Architecture

## Overview

Community Hero is a Flutter Android application built with **Clean Architecture + MVVM**, using **Riverpod** for state management and **go_router** for navigation.

## Layer Structure

```
Presentation (UI + ViewModels/Providers)
        ↓
Domain (Entities, Repository Interfaces, Use Cases)
        ↓
Data (Models, Repository Implementations, Data Sources)
        ↓
Services (Firebase, AI, Maps, Notifications, Storage)
```

## Backend Architecture

| Component | Technology | Purpose |
|-----------|------------|---------|
| Auth | Firebase Auth | Google, Email, Phone OTP |
| Database | Cloud Firestore | Issues, users, comments, gamification |
| Storage | Firebase Storage | Issue media uploads |
| Functions | Node.js Cloud Functions | Issue create, AI pipeline, notifications, admin assign |
| Push | FCM | Real-time alerts |
| Maps | Google Maps SDK | Issue mapping, clustering, heatmap |

## State Management

- `StateNotifierProvider` for auth, settings, issues
- `Provider` for services and derived state
- Mock repositories when Firebase is not configured

## Navigation

Shell route with bottom navigation (Home, Map, Community, Rewards, Profile) plus standalone routes for Report, Issue Detail, Admin, etc.

## Security

- Firestore RBAC via `firestore.rules`
- Role-based UI gates (admin, volunteer)
- Encrypted preferences stub (`SecurePrefsService`)
- Offline sync queue for pending operations

## Offline Mode

`OfflineSyncQueue` stores pending report/create operations in SharedPreferences until connectivity is restored.

## Key Directories

- `lib/core/` — Theme, router, constants, DI
- `lib/domain/` — Business entities and contracts
- `lib/data/` — Mock/Firebase data layer
- `lib/presentation/` — Screens, widgets, providers
- `lib/services/` — External integrations
- `functions/` — Cloud Functions

See also: [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md), [AI_ARCHITECTURE.md](AI_ARCHITECTURE.md), [API_DOCUMENTATION.md](API_DOCUMENTATION.md)
