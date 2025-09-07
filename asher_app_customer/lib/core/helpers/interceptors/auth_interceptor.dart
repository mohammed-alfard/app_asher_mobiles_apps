import 'package:dio/dio.dart';
import 'package:asher_app_customer/core/user_data/source/user_local_datasource.dart';

class AuthInterceptor extends Interceptor {
  final UserLocalDatasource _userLocalDataSource;

  AuthInterceptor(this._userLocalDataSource);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final authToken = _userLocalDataSource.getUserToken();

      if (authToken != null) {
        options.headers['Authorization'] = 'Bearer ${authToken.accessToken}';
      }

      // Log the outgoing request for debugging purposes
      print("Request URL: ${options.uri}");
      print("Request Headers: ${options.headers}");

      return handler.next(options); // Continue with the request
    } catch (e) {
      print("Error during request: $e");
      return handler.reject(DioException(requestOptions: options));
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      //    NavigatorHelper.push(const LoginScreenCustomer());
    }
    print("Error: ${err.message}");
    return handler.next(err); // Let the error propagate or handle it here
  }
}
