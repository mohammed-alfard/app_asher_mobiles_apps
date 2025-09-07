// screens/chat_list_screen.dart
import 'package:asher_app_customer/features/chat/data/models/chat_list_model.dart';
import 'package:flutter/material.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  _ChatListScreenState createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  // Updated brand color - Orange color scheme
  final Color primaryColor = Color(0xFFE2652B);
  final Color secondaryColor = Color(0xFFFFE0D0);
  final Color backgroundColor = Color(0xFFF8F9FA);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = Color(0xFF1A1A1A);
  final Color textSecondary = Color(0xFF6B7280);

  final List<ChatListModel> chats = [
    ChatListModel(
      id: '1',
      name: 'سارة جونسون',
      lastMessage: 'مرحباً! كيف حالك اليوم؟',
      imageUrl: '',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isOnline: true,
      unreadCount: 2,
    ),
    ChatListModel(
      id: '2',
      name: 'مايك تشن',
      lastMessage: 'لنتقابل غداً لتناول القهوة',
      imageUrl: '',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isOnline: false,
      unreadCount: 0,
    ),
    ChatListModel(
      id: '3',
      name: 'إيما ديفيس',
      lastMessage: 'هل رأيت متطلبات المشروع الجديدة؟',
      imageUrl: '',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      isOnline: true,
      unreadCount: 1,
    ),
    ChatListModel(
      id: '4',
      name: 'أليكس رودريجيز',
      lastMessage: 'شكراً على مساعدتك البارحة!',
      imageUrl: '',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isOnline: false,
      unreadCount: 0,
    ),
    ChatListModel(
      id: '5',
      name: 'ليزا وانغ',
      lastMessage: 'تم تأجيل الاجتماع إلى الساعة 3 مساءً',
      imageUrl: '',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isOnline: false,
      unreadCount: 3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: surfaceColor,
        elevation: 0.5,
        centerTitle: true,
        title: Text(
          'المحادثات',
          style: TextStyle(
            color: textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: primaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: primaryColor, size: 26),
            onPressed: () {},
          ),
          SizedBox(width: 8),
        ],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: chats.length,
        separatorBuilder: (context, index) => SizedBox(height: 12),
        itemBuilder: (context, index) {
          final chat = chats[index];
          return _buildChatItem(chat);
        },
      ),
    );
  }

  Widget _buildChatItem(ChatListModel chat) {
    String initial = chat.name.isNotEmpty ? chat.name[0] : "";
    
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Stack(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: secondaryColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  initial,
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          ],
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                chat.name,
                style: TextStyle(
                  fontWeight: FontWeight.w600, 
                  fontSize: 16,
                  color: textPrimary,
                ),
              ),
            ),
            Text(
              _getTimeAgo(chat.timestamp),
              style: TextStyle(
                color: textSecondary, 
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(top: 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  chat.lastMessage,
                  style: TextStyle(
                    color: textSecondary, 
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (chat.unreadCount > 0)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    chat.unreadCount.toString(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
        onTap: () {
          // Navigate to chat screen
        },
      ),
    );
  }

  // Arabic time ago function
  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) return 'الآن';
    if (difference.inMinutes < 60) return 'منذ ${difference.inMinutes} دقيقة';
    if (difference.inHours < 24) return 'منذ ${difference.inHours} ساعة';
    if (difference.inDays < 7) return 'منذ ${difference.inDays} يوم';
    return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
  }
}