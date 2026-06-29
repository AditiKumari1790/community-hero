# Firestore Database Schema

> Also see `schema.md` for collection quick reference.

## Collections

### users
| Field | Type | Description |
|-------|------|-------------|
| id | string | Document ID = Auth UID |
| displayName | string | User display name |
| email | string | Email address |
| phone | string? | Phone number |
| photoUrl | string? | Avatar URL |
| role | string | guest, citizen, volunteer, worker, admin |
| xp | number | Experience points |
| coins | number | Reward coins |
| reputation | number | Community reputation score |
| streakDays | number | Reporting streak |
| rank | string | Hero rank tier |
| badges | array<string> | Earned badge IDs |
| departmentId | string? | For workers |
| fcmToken | string? | Push notification token |
| createdAt | timestamp | Account creation |
| updatedAt | timestamp | Last update |

### issues
| Field | Type | Description |
|-------|------|-------------|
| id | string | Issue ID |
| title | string | Short title |
| description | string | Full description |
| category | string | Issue category enum |
| status | string | Pipeline status |
| latitude | number | Geo lat |
| longitude | number | Geo lng |
| address | string | Human-readable address |
| reporterId | string | FK → users |
| imageUrls | array<string> | Photo URLs |
| videoUrl | string? | Video URL |
| voteCount | number | Upvotes |
| commentCount | number | Comment count |
| aiAnalysis | map | AI classification results |
| priority | string | low, medium, high, critical |
| departmentId | string? | Assigned department |
| workerId | string? | Assigned worker |
| eta | timestamp? | Estimated resolution |
| riskScore | number | 0-100 risk score |
| timeline | array<map> | Status history |
| isVerified | boolean | Community verified |
| createdAt | timestamp | Created |
| updatedAt | timestamp | Updated |

### comments
| Field | Type |
|-------|------|
| id, issueId, userId, userName, content, isOfficial, createdAt |

### votes
| Field | Type |
|-------|------|
| id, issueId, userId, createdAt |

### rewards
| Field | Type |
|-------|------|
| id, userId, type, amount, reason, createdAt |

### departments
| Field | Type |
|-------|------|
| id, name, email, phone, categories, avgResolutionDays |

### workers
| Field | Type |
|-------|------|
| id, userId, departmentId, activeIssues, completedCount |

### notifications
| Field | Type |
|-------|------|
| id, userId, title, body, type, isRead, createdAt |

### analytics
| Field | Type |
|-------|------|
| id, date, categoryCounts, resolutionMetrics, heatmapData |

### reports
| Field | Type |
|-------|------|
| id, type, period, data, generatedAt |

### verifications
| Field | Type |
|-------|------|
| id, issueId, userId, type, verified, createdAt |

### achievements
| Field | Type |
|-------|------|
| id, title, description, icon, xpReward, criteria |

### chat_messages
| Field | Type |
|-------|------|
| id, userId, content, isUser, sessionId, createdAt |

## Status Pipeline

`reported → ai_verified → community_verified → authority_accepted → worker_assigned → in_progress → inspection → resolved → closed | rejected`

## Indexes

See `firestore.indexes.json` for composite indexes on:
- issues (status + createdAt)
- issues (category + geo)
- issues (reporterId + createdAt)
- comments (issueId + createdAt)
- notifications (userId + createdAt)
