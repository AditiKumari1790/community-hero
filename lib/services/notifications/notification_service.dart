/// Firebase Cloud Messaging + local notifications stub.
class NotificationService {
  Future<void> initialize() async {}

  Future<String?> getToken() async => null;

  Future<void> subscribeToTopic(String topic) async {}

  Future<void> showLocalNotification({
    required String title,
    required String body,
  }) async {}
}
