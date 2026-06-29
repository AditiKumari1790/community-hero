# Authentication Flow

## Supported Methods

| Method | Status | Implementation |
|--------|--------|----------------|
| Google Sign-In | Stub + Firebase ready | `AuthNotifier.signInWithGoogle()` |
| Email/Password | Stub + Firebase ready | `AuthNotifier.signInWithEmail()` |
| Phone OTP | Stub | `AuthNotifier.signInWithPhone()` |
| Guest | Mock | `AuthNotifier.signInAsGuest()` |
| Biometric | Stub | `local_auth` via `authenticateWithBiometrics()` |

## Flow Diagram

```mermaid
sequenceDiagram
    participant User
    participant App
    participant FirebaseAuth
    participant Firestore

    User->>App: Open app
    App->>App: Splash (load prefs)
    alt First launch
        App->>User: Onboarding slides
    end
    App->>User: Login screen
    User->>App: Choose auth method
    App->>FirebaseAuth: Authenticate
    FirebaseAuth-->>App: Auth token
    App->>Firestore: Fetch/create user profile
    Firestore-->>App: User document (role, xp)
    App->>User: Home Dashboard
```

## User Roles (RBAC)

| Role | Permissions |
|------|-------------|
| guest | View issues, limited report |
| citizen | Full report, vote, comment |
| volunteer | Verify issues, volunteer dashboard |
| worker | Update issue status, assign tasks |
| admin | Assign workers, analytics, admin dashboard |

Role stored in `users.role`, enforced by `firestore.rules`.

## Session Management

- Firebase Auth persistence (when configured)
- Guest/mock sessions via Riverpod `AuthNotifier`
- Sign out clears auth state → redirects to login

## Security Notes

- Never store passwords locally
- FCM tokens stored in user document
- Biometric auth re-triggers session (stub)
- Encrypted prefs for sensitive settings (stub)

## Code References

- `lib/presentation/providers/auth_provider.dart`
- `lib/services/auth/auth_service.dart`
- `lib/presentation/screens/auth/login_screen.dart`
- `firestore.rules` — RBAC rules
