import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:asher_app_customer/core/config/app_config.dart';
import 'package:asher_app_customer/core/helpers/interceptors/auth_interceptor.dart';
import 'package:asher_app_customer/core/helpers/interceptors/language_interceptor.dart';
import 'package:asher_app_customer/di/init_dependencies.dart';

class DioHelper {
  final Dio _dio;
  final AppConfig _appConfig;
  DioHelper(this._dio, this._appConfig) {
    _dio.interceptors.add(serviceLocator<AuthInterceptor>());
    _dio.interceptors.add(serviceLocator<LanguageInterceptor>());
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
    );
  }

  Future<Response> getData<T>({
    required String url,
    Map<String, dynamic>? query,
  }) async {
    final response = await _dio.get(
      url,
      options: Options(
        headers: {
          'Accept-Language': 'ar',
          'Accept-Secret-Key': 'zAyuqt8Fb#&*t-rnL3q%\$',
          'device_token': _appConfig.deviceToken,
        },
      ),
      queryParameters: query,
    );

    return response;
  }

  Future<Response> postData({
    required String url,
    dynamic data,
    Options? options,
    bool isFormData = false,
    Function(double)? onProgress,
  }) async {
    options ??= Options();
    options.headers ??= {};
    options.headers!.addAll({
      'Accept': isFormData ? 'multipart/form-data' : 'application/json',
      'Accept-Language': 'ar',

      'device_token': _appConfig.deviceToken,
    });
    print('\$');
    return await _dio.post(
      url,
      data: data,
      options: options,
      onSendProgress: (count, total) {
        if (onProgress != null) {
          if (total != -1) {
            // Calculate progress percentage
            double progress = (count / total) * 100;
            onProgress(progress); // Send progress to the Bloc
          }
        }
      },
    );
  }

  Future<Response> putData<T>({
    required String url,
    required T data,
    Options? options,
  }) async => await _dio.put(url, data: data, options: options);

  Future<Response> deleteData<T>({
    required String url,
    T? data,
    Options? options,
    Map<String, dynamic>? query,
  }) async => await _dio.delete(
    url,
    data: data,
    options: Options(
      headers: {
        'Accept-Language': 'ar',
        'Accept-Secret-Key': 'zAyuqt8Fb#&*t-rnL3q%\$',
      },
    ),
    queryParameters: query,
  );

  Future<Response> downloadFile({
    required String url,
    required String savePath,
    required Function(double) onProgress,
  }) async {
    final response = await _dio.download(
      url,
      savePath,
      onReceiveProgress: (count, total) {
        if (total != -1) {
          // Calculate progress percentage
          double progress = (count / total) * 100;
          onProgress(progress); // Send progress to the Bloc
        }
      },
      options: Options(
        headers: {
          'Accept-Language': 'ar',
          'Accept-Secret-Key': 'zAyuqt8Fb#&*t-rnL3q%\$',
        },
      ),
    );
    return response;
  }

  static String _handlingStatusCodeFailures({
    required Response? response,
    String? message,
    String? error,
  }) {
    switch (response?.statusCode) {
      case 400:
        return message!.isNotEmpty ? message : 'BadRequestFailure';
      case 401:
        return message!.isNotEmpty ? message : 'UnauthorizedFailure';
      case 403:
        return message!.isNotEmpty ? message : 'ForbiddenFailure';
      case 404:
        return message!.isNotEmpty ? message : 'NotFoundFailure';
      case 409:
        return message!.isNotEmpty ? message : 'ConflictFailure';
      case 500:
        return message!.isNotEmpty ? message : 'InternalServerErrorFailure';
      case 503:
        return message!.isNotEmpty ? message : 'ServiceUnavailableFailure';
      default:
        return message!.isNotEmpty ? message : 'UnknownFailure';
    }
  }

  static String handlingDioFailures({
    required DioException dioException,
    Response? response,
    String? message,
    String? error,
  }) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return 'ConnectTimeoutFailure';
      case DioExceptionType.sendTimeout:
        return 'SendTimeoutFailure';
      case DioExceptionType.receiveTimeout:
        return 'ReceiveTimeoutFailure';
      case DioExceptionType.badResponse:
        return _handlingStatusCodeFailures(
          response: response ?? dioException.response,
          message: message,
          error: error,
        );
      case DioExceptionType.cancel:
        return 'CancelRequestFailure';
      case DioExceptionType.connectionError:
        return 'ConnectionErrorFailure';
      case DioExceptionType.badCertificate:
        return 'BadCertificateFailure';
      case DioExceptionType.unknown:
        return 'UnknownFailure';
    }
  }
}
