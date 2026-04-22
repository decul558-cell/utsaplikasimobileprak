class CommentModel {
  final String id;
  final String ticketId;
  final String userId;
  final String userName;
  final String userRole;
  final String message;
  final DateTime createdAt;
  bool isInternal; // catatan internal helpdesk

  CommentModel({
    required this.id,
    required this.ticketId,
    required this.userId,
    required this.userName,
    required this.userRole,
    required this.message,
    required this.createdAt,
    this.isInternal = false,
  });
}
