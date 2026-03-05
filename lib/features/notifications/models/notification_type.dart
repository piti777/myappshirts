enum NotificationType { order, delivery, promo, payment }

class NotificationsItem {
  final String title;
  final String message;
  final DateTime time;
  final NotificationType type;
  final bool isRead;

  const NotificationsItem({
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}
