# Wireframes & Navigation Flow

## Navigation Flow

```mermaid
flowchart TD
    Splash --> Onboarding
    Onboarding --> Login
    Login --> Home
    Home --> Map
    Home --> Community
    Home --> Rewards
    Home --> Profile
    Home --> Report
    Home --> AIAssistant
    Home --> Impact
    Home --> Leaderboard
    Home --> Notifications
    Map --> IssueDetail
    Home --> IssueDetail
    Report --> Home
    Profile --> Settings
    Home --> Admin
    Home --> Volunteer
```

## Screen Wireframes

### Splash
```
┌─────────────────────────┐
│     [City Skyline]      │
│                         │
│    COMMUNITY HERO       │
│  See It. Report It.     │
│       Fix It.           │
│                         │
│   [████████░░] 80%      │
│   Loading community...  │
└─────────────────────────┘
```

### Home Dashboard
```
┌─────────────────────────┐
│ Hello, Alex    🔔 🤖    │
├─────────────────────────┤
│ [Hero Rank Badge]       │
│ [Stats: Resolved|XP|Rank│
│ [Volunteer|Impact|Admin]│
│ [Weather & Alerts]      │
│ [Emergency Numbers]     │
│ Nearby Issues           │
│ ┌─────────────────────┐ │
│ │ Issue Card          │ │
│ └─────────────────────┘ │
│              [+ Report] │
│ [Home][Map][Comm][Rwd][P]│
└─────────────────────────┘
```

### Report Issue
```
┌─────────────────────────┐
│ ← Report Issue          │
│ [Cam][Gal][Vid][Voice]  │
│ ┌ AI Analysis ─────────┐│
│ │ Category: Road 89%   ││
│ │ Priority ████░░ 82%  ││
│ └──────────────────────┘│
│ Title: [____________]   │
│ Description: [________] │
│ Location: Auto-detected │
│ [Category chips...]     │
│ [    Submit Report    ] │
└─────────────────────────┘
```

### Issue Detail
```
┌─────────────────────────┐
│ [Image Carousel]        │
│ Road Damage | In Progress│
│ Description text...     │
│ [Address|Priority|ETA]  │
│ Status Timeline         │
│ ○ Reported              │
│ ○ AI Verified           │
│ ● In Progress           │
│ Comments + Votes        │
└─────────────────────────┘
```

### Map
```
┌─────────────────────────┐
│ Issue Map    [Heat][📍] │
│ ┌─────────────────────┐ │
│ │  Google Maps View   │ │
│ │  ● ● ●  markers     │ │
│ └─────────────────────┘ │
│ [Issue cards carousel]  │
└─────────────────────────┘
```

### AI Assistant
```
┌─────────────────────────┐
│ AI Assistant            │
│ ┌──────────────────┐    │
│ │ Bot: How can I   │    │
│ │ help?            │    │
│ │         You: ... │    │
│ └──────────────────┘    │
│ [Ask anything...] [Send]│
└─────────────────────────┘
```

### Admin Dashboard
```
┌─────────────────────────┐
│ Admin Dashboard         │
│ [Open|Progress|Resolved]│
│ Pending Assignments     │
│ Issue #1001 [Assign]    │
│ Department Performance  │
└─────────────────────────┘
```

### Impact Dashboard
```
┌─────────────────────────┐
│ Impact Dashboard        │
│ [Resolved: 1,247 +12%]  │
│ [Bar Chart by Category] │
│ [Pie: Dept Performance] │
│ [Heatmap Insights]      │
└─────────────────────────┘
```

See individual screen implementations in `lib/presentation/screens/`.
