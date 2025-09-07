class RouteRedirectManagerHelper {
    static final RouteRedirectManagerHelper _instance = RouteRedirectManagerHelper._internal();

  factory RouteRedirectManagerHelper() {
    return _instance;
  }

  RouteRedirectManagerHelper._internal();

  String? _savedRoute;

  // Get the current saved route
  String? get savedRoute => _savedRoute;

  // Set the saved route
  set savedRoute(String? route) {
    _savedRoute = route;
  }
}