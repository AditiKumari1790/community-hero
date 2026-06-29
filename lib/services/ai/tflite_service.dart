import 'dart:typed_data';

/// TensorFlow Lite integration stubs.
/// Place .tflite models in assets/models/ and load with tflite_flutter.
class TfliteService {
  Future<void> initialize() async {}

  Future<List<String>> classifyIssue(Uint8List imageBytes) async {
    return ['road_damage'];
  }

  Future<List<Map<String, dynamic>>> detectObjects(Uint8List imageBytes) async {
    return [
      {'label': 'pothole', 'confidence': 0.91, 'x': 0.2, 'y': 0.3},
    ];
  }

  Future<String> runOcr(Uint8List imageBytes) async {
    return 'STOP';
  }

  Future<String> transcribeAudio(Uint8List audioBytes) async {
    return 'Voice note transcription stub';
  }
}
