# UI Design System

## Brand

- **App Name:** Community Hero
- **Tagline:** See It. Report It. Fix It.

## Typography

| Role | Font | Weight |
|------|------|--------|
| Display | Poppins | Bold (700) |
| Headlines | Poppins | SemiBold (600) |
| Body | Inter | Regular (400) |
| Labels | Inter | SemiBold (600) |

Loaded via `google_fonts` package.

## Color Palette

| Token | Hex | Usage |
|-------|-----|-------|
| Primary | `#2E7D32` | CTAs, nav selected, success |
| Secondary | `#4CAF50` | Accents, progress |
| Accent | `#00BCD4` | AI features, info |
| Warning | `#F57C00` | Alerts, pending |
| Danger | `#D32F2F` | Emergency, errors |
| Background | `#F8FAFC` | Light scaffold |
| Dark Background | `#0F172A` | Dark scaffold |

## Spacing Scale

4 / 8 / 16 / 24 / 32 / 48 px (xs → xxl)

## Components

| Component | File | Description |
|-----------|------|-------------|
| GlassCard | `glass_card.dart` | Glassmorphism container |
| GradientButton | `gradient_button.dart` | Primary CTA |
| IssueCard | `issue_card.dart` | Issue list item |
| StatusBadge | `status_badge.dart` | Pipeline status chip |
| CategoryChip | `category_chip.dart` | Category with marker color |
| SkeletonLoader | `skeleton_loader.dart` | Shimmer loading |
| ReputationBadge | `reputation_badge.dart` | Hero rank display |
| TimelineWidget | `timeline_widget.dart` | Status timeline |
| AppBottomNavBar | `bottom_nav_bar.dart` | Main navigation |

## Visual Style

- **Glassmorphism:** Blur + semi-transparent surfaces
- **Cards:** 20px border radius, soft shadows
- **Buttons:** 16px radius, gradient fills with glow
- **Animations:** `flutter_animate` for page transitions
- **Loading:** Shimmer skeletons via `shimmer` package
- **Charts:** `fl_chart` for impact dashboard

## Accessibility

- Semantic labels on interactive elements
- Large text toggle (1.2x scale)
- High contrast mode
- Dark mode support

## Material 3

Uses Material 3 theming with seed color `#2E7D32` and dynamic color support.
