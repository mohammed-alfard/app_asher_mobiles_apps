import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:asher_app_customer/core/constants.dart';

class LanguageInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final locale = Constants.navigateKey.currentContext == null
          ? 'ar'
          : Localizations.localeOf(
              Constants.navigateKey.currentContext!,
            ).languageCode;
      options.headers.update(
        'Accept-Language',
        (value) => locale,
        ifAbsent: () => locale,
      );
    } catch (e) {
      log(e.toString());
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    return handler.next(err);
  }
}
