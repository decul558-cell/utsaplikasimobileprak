class TicketModel {
  final String id;
  String title;
  String description;
  String status; // 'open' | 'in_progress' | 'resolved' | 'closed'
  String category;
  String priority; // 'low' | 'medium' | 'high' | 'critical'
  final String createdBy;
  String? assignedTo;
  final DateTime createdAt;
  DateTime updatedAt;
  List<String> attachments;
  int viewCount;

  TicketModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.category,
    required this.priority,
    required this.createdBy,
    this.assignedTo,
    required this.createdAt,
    DateTime? updatedAt,
    List<String>? attachments,
    this.viewCount = 0,
  })  : updatedAt = updatedAt ?? createdAt,
        attachments = attachments ?? [];

  String get ticketNumber => '#TK-${id.substring(0, 6).toUpperCase()}';

  bool get isActive => status == 'open' || status == 'in_progress';
  bool get isResolved => status == 'resolved' || status == 'closed';
}
