import 'package:flutter/material.dart';
import 'package:asher_app_customer/core/constants.dart';

class NavigatorHelper {
  /// Navigate to a new route and let the old route
  static Future<dynamic> push(Widget page, {BuildContext? ctx}) {
    BuildContext context = ctx ?? Constants.navigateKey.currentState!.context;
    return Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  /// Navigate to a new route and finishing the old route
  static Future<dynamic> pushReplacement(Widget page, {BuildContext? ctx}) {
    BuildContext context = ctx ?? Constants.navigateKey.currentState!.context;
    return Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => page),
      (Route<dynamic> route) => false, // Removing all routes
    );
  }

  /// Navigate to a new route and finish all previous routes
  static Future<dynamic> pushReplacementX(Widget page, BuildContext context) {
    return Navigator.of(context).pushAndRemoveUntil<void>(
      MaterialPageRoute<void>(builder: (BuildContext context) => page),
      ModalRoute.withName('/'),
    );
  }

  /// GO back method
  static void pop() {
    return Navigator.pop(Constants.navigateKey.currentState!.context);
  }

  /// Restart the app
  static Future<dynamic> restart() => Navigator.pushNamedAndRemoveUntil(
    Constants.navigateKey.currentState!.context,
    '/',
    (_) => false,
  );

  // static void navigateToLogin(BuildContext context) {
  //   // Save the current route before navigating to the login screen
  //   final currentRoute = ModalRoute.of(context)?.settings.name ?? '/';

  //   // Save the current route in the RouteRedirectManager
  //   RouteRedirectManagerHelper().savedRoute = currentRoute;

  //   // Navigate to the Login Screen
  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(builder: (context) => const LoginScreen()),
  //   );
  // }
}
