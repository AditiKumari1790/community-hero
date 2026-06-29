import 'dart:typed_data';

/// Firebase Storage wrapper stub.
class StorageService {
  Future<String> uploadIssueImage(String issueId, Uint8List bytes) async {
    return 'https://placeholder.communityhero.app/issues/$issueId/image.jpg';
  }

  Future<String> uploadIssueVideo(String issueId, String path) async {
    return 'https://placeholder.communityhero.app/issues/$issueId/video.mp4';
  }
}
