class UserModel {
  final String id;
  final String name;
  final String email;
  final String role; // 'user' | 'helpdesk' | 'admin'
  final String department;
  final String avatarInitials;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.department = '',
    String? avatarInitials,
  }) : avatarInitials = avatarInitials ?? _generateInitials(name);

  static String _generateInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  String get roleBadge {
    switch (role) {
      case 'admin': return 'Admin';
      case 'helpdesk': return 'Helpdesk';
      default: return 'User';
    }
  }
}
