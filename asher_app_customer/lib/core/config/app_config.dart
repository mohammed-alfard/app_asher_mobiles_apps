import 'dart:ui';

class AppConfig {
  String? _deviceToken;
  Locale? _locale;

  String? get deviceToken => _deviceToken;
  Locale? get locale => _locale;

  void updateToken({String? token}) {
    print(token);
    _deviceToken = token;
  }

  void updateLocal({Locale? local}) {
    _locale = local;
  }
}
