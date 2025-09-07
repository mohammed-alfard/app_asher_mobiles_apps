import 'package:flutter/foundation.dart';
import 'package:share_plus/share_plus.dart';

class ShareHelper {
  /// مشاركة نص عام
  static Future<void> shareText(String text, {String? subject}) async {
    try {
      await SharePlus.instance.share(ShareParams(text:text, subject: subject));
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("❌ ShareHelper.shareText error: $e");
        print(stackTrace);
      }
      // تقدر هنا تسوي logging للـ backend أو تعرض SnackBar
    }
  }

  /// مشاركة رابط دعوة
  static Future<void> shareReferralLink(String referralLink) async {
    try {
      final message = '''
جرّب تطبيقنا للحجوزات 🏨  
سجّل عبر هذا الرابط لتحصل على مكافأة 🎁:  
$referralLink
''';

      await SharePlus.instance.share(ShareParams(text: message, subject: "دعوة خاصة لك!"));
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("❌ ShareHelper.shareReferralLink error: $e");
        print(stackTrace);
      }
      // هنا ممكن تعرض تنبيه للمستخدم بدل الكراش
    }
  }
}
