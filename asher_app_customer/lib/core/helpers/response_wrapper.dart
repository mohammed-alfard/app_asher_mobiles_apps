import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:asher_app_customer/core/failures/failures.dart';

class ResponseWrapper<T> extends Equatable {
  final T? data;
  final bool? success;
  final String? message;
  final int? code;

  const ResponseWrapper({this.data, this.success, this.message, this.code});

  factory ResponseWrapper.fromResponse(Response response, T responseData) {
    return ResponseWrapper<T>(
      data: responseData,
      success: true,
      message: response.data['message'],
      code: response.statusCode,
    );
  }

  factory ResponseWrapper.fromError(Failure failure, {String? customMessage}) {
    return ResponseWrapper<T>(
      success: false,
      message: customMessage ?? failure.message,
    );
  }

  ResponseWrapper<T> copyWith({
    T? data,
    bool? success,
    String? message,
    int? code,
  }) {
    return ResponseWrapper<T>(
      data: data ?? this.data,
      success: success ?? this.success,
      message: message ?? this.message,
      code: code ?? this.code,
    );
  }

  factory ResponseWrapper.fromSuccess({T? data, String? message, int? code}) {
    return ResponseWrapper<T>(
      success: true,
      message: message,
      code: code,
      data: data,
    );
  }

  @override
  List<Object?> get props => [data, success, message, code];
}
