# Testing Strategy

## Test Pyramid

| Layer | Tool | Coverage Target |
|-------|------|-----------------|
| Unit | flutter_test | Domain, services, providers |
| Widget | flutter_test | Components, screens |
| Integration | integration_test | Auth flow, report flow |
| E2E | Patrol / manual | Full user journeys |

## Unit Tests

Test targets:
- `AiService` mock responses
- `AuthNotifier` state transitions
- `IssuesNotifier` filtering (trending, nearby, resolved)
- `OfflineSyncQueue` enqueue/dequeue
- Repository implementations

```bash
flutter test test/unit/
```

## Widget Tests

Test targets:
- `GlassCard`, `GradientButton`, `IssueCard` rendering
- `StatusBadge` color mapping
- `TimelineWidget` entry count
- Screen smoke tests with `ProviderScope`

```bash
flutter test test/widget/
```

## Integration Tests

Critical flows:
1. Splash → Onboarding → Login → Home
2. Home → Report → Submit (mock)
3. Home → Issue Detail → Vote
4. Settings → Dark mode toggle

```bash
flutter test integration_test/
```

## Static Analysis

```bash
flutter analyze
dart format lib/ --set-exit-if-changed
```

## Mock Strategy

- Use `MockData` for offline/demo mode
- Override Riverpod providers in tests
- Firebase emulator for integration tests

## Accessibility Testing

- Verify `Semantics` on FAB, nav items
- Test large text mode (1.2x scale)
- Test high contrast theme
- TalkBack navigation audit

## Performance

- Profile with Flutter DevTools
- Lazy-load issue lists
- Cache network images via `cached_network_image`
