// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "email_is_not_valid": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني غير صالح",
    ),
    "error": MessageLookupByLibrary.simpleMessage("خطاء"),
    "invalid_number": MessageLookupByLibrary.simpleMessage("رقم غير صالح"),
    "last_7_days": MessageLookupByLibrary.simpleMessage("آخر 7 أيام"),
    "must_choose": MessageLookupByLibrary.simpleMessage(" يجب الاختيار"),
    "no_internet_connection": MessageLookupByLibrary.simpleMessage(
      "لا يوجد اتصال بالإنترنت",
    ),
    "password_must_be_at_least_8_characters":
        MessageLookupByLibrary.simpleMessage(
          "يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل",
        ),
    "phone_number_must_be_at_least_10_numbers":
        MessageLookupByLibrary.simpleMessage(
          "يجب أن يتكون رقم الهاتف من 9 أرقام على الأقل",
        ),
    "phone_number_must_start_with_05": MessageLookupByLibrary.simpleMessage(
      "يجب أن يبدأ رقم الهاتف بـ 05",
    ),
    "please_activate_the_location_feature":
        MessageLookupByLibrary.simpleMessage("الرجاء تفعيل خاصية الموقع"),
    "please_check_your_connection": MessageLookupByLibrary.simpleMessage(
      "الرجاء التحقق من اتصالك بالانترنت",
    ),
    "the_count_must_be_greater_than_or_equal_to_2":
        MessageLookupByLibrary.simpleMessage(
          "يجب أن يكون العدد أكبر من أو يساوي 2",
        ),
    "the_service_is_not_available_on_your_device":
        MessageLookupByLibrary.simpleMessage("الخدمة غير متوفرة على جهازك"),
    "the_two_passwords_do_not_match": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور غير متطابقة",
    ),
    "this_field_can_not_be_empty": MessageLookupByLibrary.simpleMessage(
      "هذا الحقل لا يمكن أن يكون فارغًا",
    ),
    "today": MessageLookupByLibrary.simpleMessage("اليوم"),
    "yesterday": MessageLookupByLibrary.simpleMessage("أمس"),
    "you_must_agree_to_the_terms_and_conditions":
        MessageLookupByLibrary.simpleMessage(
          "يجب أن توافق على الشروط والأحكام",
        ),
  };
}
