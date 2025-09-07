import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

abstract class ConnectionChecker {
  Future<bool> getConnectionStatus();
}

class ConnectionCheckerConnectivity implements ConnectionChecker {
  @override
  Future<bool> getConnectionStatus() async {
    bool result = await InternetConnection().hasInternetAccess;

    return result;
  }
}
