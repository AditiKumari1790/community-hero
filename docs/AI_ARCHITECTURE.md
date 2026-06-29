# AI Architecture

## Overview

Community Hero uses a hybrid AI stack:
1. **Google Gemini API** — Cloud-based NLP and vision analysis
2. **TensorFlow Lite (stubs)** — On-device OCR, object detection, speech-to-text

Implementation: `lib/services/ai/ai_service.dart`

## Models & Capabilities

| Capability | Engine | UX Location |
|------------|--------|-------------|
| Image classification | Gemini Vision | Report Issue — auto-categorization |
| Object detection | TFLite stub | Report Issue — detection overlay |
| OCR | TFLite stub | Report Issue — text from signs/labels |
| Speech-to-text | TFLite stub | Report Issue — voice description |
| Duplicate detection | Gemini + geo | Report Issue — duplicate banner |
| Spam/fake detection | Gemini | Issue Details — trust badge |
| Sentiment analysis | Gemini | Comments — moderation hint |
| Summarization | Gemini | AI Assistant chat |
| Priority prediction | Gemini | Admin Dashboard |
| Repair time prediction | Gemini | Issue Details — ETA |
| Department routing | Gemini | Report Issue — department field |
| Risk scoring | Gemini | Report Issue + Issue Details |
| Weather/traffic impact | Gemini stub | Impact Dashboard |

## Pipeline: Report Submission

```mermaid
sequenceDiagram
    User->>App: Capture photo + description
    App->>TFLite: OCR + Object Detection
    App->>Gemini: Classify image + text
    Gemini-->>App: Category, confidence, priority, dept
    App->>Gemini: Duplicate check (geo + semantic)
    App->>Firestore: Create issue (or offline queue)
    Firestore->>CloudFunction: processIssueWithAi trigger
    CloudFunction->>Gemini: Server-side verification
    CloudFunction->>Firestore: Update ai_verified status
```

## Configuration

Set Gemini API key via dart-define:
```bash
flutter run --dart-define=GEMINI_API_KEY=your_key_here
```

Without key, app uses mock AI responses.

## TFLite Integration (Future)

Place models in `assets/models/`:
- `issue_classifier.tflite`
- `object_detector.tflite`
- `ocr_model.tflite`

Load via `tflite_flutter` package (stub references in `AiService`).

## Confidence UI

Report screen displays confidence bars for:
- Category classification
- Priority level
- Risk score

Values shown as percentages with `LinearProgressIndicator`.
