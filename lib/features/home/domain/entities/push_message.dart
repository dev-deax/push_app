class PushMessage {
  final String? messageId;
  final String title;
  final String body;
  final DateTime sentAt;
  final Map<String, dynamic>? data;
  final String? image;

  PushMessage({
    required this.title,
    required this.body,
    required this.sentAt,
    this.messageId,
    this.data,
    this.image,
  });

  @override
  String toString() => 'PushMessage(messageId: $messageId, title: $title, body: $body, sentAt: $sentAt, data: $data, image: $image)';
}
