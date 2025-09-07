// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `خطاء`
  String get error {
    return Intl.message('خطاء', name: 'error', desc: '', args: []);
  }

  /// `هذا الحقل لا يمكن أن يكون فارغًا`
  String get this_field_can_not_be_empty {
    return Intl.message(
      'هذا الحقل لا يمكن أن يكون فارغًا',
      name: 'this_field_can_not_be_empty',
      desc: '',
      args: [],
    );
  }

  /// `البريد الإلكتروني غير صالح`
  String get email_is_not_valid {
    return Intl.message(
      'البريد الإلكتروني غير صالح',
      name: 'email_is_not_valid',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل`
  String get password_must_be_at_least_8_characters {
    return Intl.message(
      'يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل',
      name: 'password_must_be_at_least_8_characters',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور غير متطابقة`
  String get the_two_passwords_do_not_match {
    return Intl.message(
      'كلمة المرور غير متطابقة',
      name: 'the_two_passwords_do_not_match',
      desc: '',
      args: [],
    );
  }

  /// `رقم غير صالح`
  String get invalid_number {
    return Intl.message(
      'رقم غير صالح',
      name: 'invalid_number',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن يكون العدد أكبر من أو يساوي 2`
  String get the_count_must_be_greater_than_or_equal_to_2 {
    return Intl.message(
      'يجب أن يكون العدد أكبر من أو يساوي 2',
      name: 'the_count_must_be_greater_than_or_equal_to_2',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن يتكون رقم الهاتف من 9 أرقام على الأقل`
  String get phone_number_must_be_at_least_10_numbers {
    return Intl.message(
      'يجب أن يتكون رقم الهاتف من 9 أرقام على الأقل',
      name: 'phone_number_must_be_at_least_10_numbers',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن يبدأ رقم الهاتف بـ 05`
  String get phone_number_must_start_with_05 {
    return Intl.message(
      'يجب أن يبدأ رقم الهاتف بـ 05',
      name: 'phone_number_must_start_with_05',
      desc: '',
      args: [],
    );
  }

  /// `يجب أن توافق على الشروط والأحكام`
  String get you_must_agree_to_the_terms_and_conditions {
    return Intl.message(
      'يجب أن توافق على الشروط والأحكام',
      name: 'you_must_agree_to_the_terms_and_conditions',
      desc: '',
      args: [],
    );
  }

  /// `لا يوجد اتصال بالإنترنت`
  String get no_internet_connection {
    return Intl.message(
      'لا يوجد اتصال بالإنترنت',
      name: 'no_internet_connection',
      desc: '',
      args: [],
    );
  }

  /// ` يجب الاختيار`
  String get must_choose {
    return Intl.message(
      ' يجب الاختيار',
      name: 'must_choose',
      desc: '',
      args: [],
    );
  }

  /// `الخدمة غير متوفرة على جهازك`
  String get the_service_is_not_available_on_your_device {
    return Intl.message(
      'الخدمة غير متوفرة على جهازك',
      name: 'the_service_is_not_available_on_your_device',
      desc: '',
      args: [],
    );
  }

  /// `الرجاء التحقق من اتصالك بالانترنت`
  String get please_check_your_connection {
    return Intl.message(
      'الرجاء التحقق من اتصالك بالانترنت',
      name: 'please_check_your_connection',
      desc: '',
      args: [],
    );
  }

  /// `الرجاء تفعيل خاصية الموقع`
  String get please_activate_the_location_feature {
    return Intl.message(
      'الرجاء تفعيل خاصية الموقع',
      name: 'please_activate_the_location_feature',
      desc: '',
      args: [],
    );
  }

  /// `اليوم`
  String get today {
    return Intl.message('اليوم', name: 'today', desc: '', args: []);
  }

  /// `أمس`
  String get yesterday {
    return Intl.message('أمس', name: 'yesterday', desc: '', args: []);
  }

  /// `آخر 7 أيام`
  String get last_7_days {
    return Intl.message('آخر 7 أيام', name: 'last_7_days', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
