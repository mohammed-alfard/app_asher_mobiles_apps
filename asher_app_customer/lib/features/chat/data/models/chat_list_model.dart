// models/chat.dart
class ChatListModel {
  final String id;
  final String name;
  final String lastMessage;
  final String imageUrl;
  final DateTime timestamp;
  final bool isOnline;
  final int unreadCount;

  ChatListModel({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.imageUrl,
    required this.timestamp,
    this.isOnline = false,
    this.unreadCount = 0,
  });

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    if (difference.inDays < 7) return '${difference.inDays}d ago';
    return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
  }
}