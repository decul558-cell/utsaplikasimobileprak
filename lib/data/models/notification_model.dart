class NotificationModel {
  final String id;
  final String ticketId;
  final String userId;
  final String title;
  final String message;
  final String type; // 'status_update' | 'new_comment' | 'assigned' | 'resolved'
  bool isRead;
  final DateTime createdAt;

  NotificationModel({
    required this.id,
    required this.ticketId,
    required this.userId,
    required this.title,
    required this.message,
    required this.type,
    this.isRead = false,
    required this.createdAt,
  });

  String get iconType {
    switch (type) {
      case 'status_update': return 'update';
      case 'new_comment': return 'comment';
      case 'assigned': return 'assigned';
      case 'resolved': return 'resolved';
      default: return 'info';
    }
  }
}
