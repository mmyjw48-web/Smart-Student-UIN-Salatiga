// lib/data/models/notification_model.dart
class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String? imageUrl;
  final String? date;
  final bool isRead;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    this.imageUrl,
    this.date,
    this.isRead = false,
  });
}
