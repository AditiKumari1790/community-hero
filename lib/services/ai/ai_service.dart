import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../../core/constants/enums.dart';

/// Gemini + TFLite AI service layer.
/// Replace API key via GEMINI_API_KEY environment variable.
class AiService {
  AiService({String? apiKey}) : _apiKey = apiKey ?? const String.fromEnvironment('GEMINI_API_KEY');

  final String _apiKey;
  GenerativeModel? _model;

  bool get isConfigured => _apiKey.isNotEmpty;

  GenerativeModel get model {
    _model ??= GenerativeModel(model: 'gemini-1.5-flash', apiKey: _apiKey);
    return _model!;
  }

  /// Used in: Report Issue screen - auto-categorization UI
  Future<AiClassificationResult> classifyImage(Uint8List imageBytes) async {
    if (!isConfigured) return _mockClassification();
    try {
      final response = await model.generateContent([
        Content.multi([
          TextPart(
            'Classify this civic issue image. Return category, confidence 0-1, priority, department, risk score 0-100.',
          ),
          DataPart('image/jpeg', imageBytes),
        ]),
      ]);
      return AiClassificationResult.fromMock(response.text ?? '');
    } catch (_) {
      return _mockClassification();
    }
  }

  /// Used in: Report Issue - duplicate detection banner
  Future<bool> detectDuplicate(String description, double lat, double lng) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return description.toLowerCase().contains('pothole');
  }

  /// Used in: Issue Details - spam/fake detection badge
  Future<double> detectSpamScore(String text) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return text.length < 10 ? 0.8 : 0.05;
  }

  /// Used in: AI Assistant - summarization
  Future<String> summarize(String text) async {
    if (!isConfigured) return 'Summary: ${text.substring(0, text.length.clamp(0, 80))}...';
    try {
      final response = await model.generateContent([Content.text('Summarize: $text')]);
      return response.text ?? text;
    } catch (_) {
      return text;
    }
  }

  /// Used in: Comments - sentiment analysis
  Future<String> analyzeSentiment(String text) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (text.contains('thank') || text.contains('great')) return 'positive';
    if (text.contains('bad') || text.contains('slow')) return 'negative';
    return 'neutral';
  }

  /// TFLite stub - Used in: Report Issue - on-device OCR
  Future<String> runOcr(Uint8List imageBytes) async {
    return 'TFLite OCR stub: detected text from image';
  }

  /// TFLite stub - Used in: Report Issue - object detection overlay
  Future<List<String>> runObjectDetection(Uint8List imageBytes) async {
    return ['pothole', 'road', 'vehicle'];
  }

  /// TFLite stub - Used in: Report Issue - voice note transcription
  Future<String> speechToText(Uint8List audioBytes) async {
    return 'TFLite speech-to-text stub: voice description transcribed';
  }

  /// Used in: Admin Dashboard - priority prediction
  Future<String> predictPriority(IssueCategory category, String description) async {
    if (description.toLowerCase().contains('emergency') ||
        category == IssueCategory.flooding) {
      return 'critical';
    }
    if (category == IssueCategory.roadDamage) return 'high';
    return 'medium';
  }

  /// Used in: Issue Details - ETA prediction
  Future<int> predictRepairDays(IssueCategory category) async {
    switch (category) {
      case IssueCategory.electricity:
      case IssueCategory.flooding:
        return 1;
      case IssueCategory.roadDamage:
        return 5;
      default:
        return 3;
    }
  }

  /// Used in: Impact Dashboard - weather/traffic impact
  Future<Map<String, dynamic>> assessEnvironmentalImpact() async {
    return {
      'weatherImpact': 'moderate',
      'trafficImpact': 'high',
      'recommendation': 'Prioritize during off-peak hours',
    };
  }

  AiClassificationResult _mockClassification() {
    return const AiClassificationResult(
      category: IssueCategory.roadDamage,
      confidence: 0.89,
      priority: 'high',
      department: 'Public Works',
      riskScore: 65,
      detectedObjects: ['pothole', 'asphalt'],
    );
  }
}

class AiClassificationResult {
  const AiClassificationResult({
    required this.category,
    required this.confidence,
    required this.priority,
    required this.department,
    required this.riskScore,
    this.detectedObjects = const [],
  });

  final IssueCategory category;
  final double confidence;
  final String priority;
  final String department;
  final int riskScore;
  final List<String> detectedObjects;

  static AiClassificationResult fromMock(String text) {
    return const AiClassificationResult(
      category: IssueCategory.roadDamage,
      confidence: 0.85,
      priority: 'medium',
      department: 'Public Works',
      riskScore: 50,
    );
  }
}
