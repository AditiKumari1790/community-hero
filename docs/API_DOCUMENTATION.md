# API Documentation — Cloud Functions

Base: Firebase Callable Functions (`us-central1` by default)

## Authentication

All endpoints require Firebase Auth unless noted. Admin endpoints require `role: admin`.

---

## createIssue

**Type:** Callable HTTPS  
**Auth:** Required

### Request
```json
{
  "title": "Pothole on Main St",
  "description": "Large pothole near intersection",
  "category": "road_damage",
  "latitude": 37.7749,
  "longitude": -122.4194,
  "address": "123 Main St",
  "mediaUrls": ["https://..."]
}
```

### Response
```json
{
  "issueId": "abc123",
  "status": "reported"
}
```

### Side Effects
Triggers `processIssueWithAi` Firestore trigger.

---

## processIssueWithAi

**Type:** Firestore Trigger (`issues/{issueId}` onCreate)  
**Auth:** N/A (server)

Runs AI classification stub, updates issue to `ai_verified`.

---

## sendNotification

**Type:** Callable HTTPS  
**Auth:** Required (worker/admin)

### Request
```json
{
  "userId": "user_uid",
  "title": "Issue Update",
  "body": "Your report is in progress",
  "type": "issue_update"
}
```

### Response
```json
{ "success": true }
```

---

## assignWorker

**Type:** Callable HTTPS  
**Auth:** Admin only

### Request
```json
{
  "issueId": "issue_id",
  "workerId": "worker_id",
  "departmentId": "dept_id",
  "eta": "2026-06-30T00:00:00Z"
}
```

### Response
```json
{ "success": true, "issueId": "issue_id" }
```

---

## Error Codes

| Code | Description |
|------|-------------|
| unauthenticated | No auth token |
| permission-denied | Insufficient role |
| invalid-argument | Missing/invalid fields |
| not-found | Resource not found |
