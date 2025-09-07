import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:asher_app_customer/core/config/app_config.dart';
import 'package:asher_app_customer/core/endpoints.dart';
import 'package:asher_app_customer/core/helpers/cache_helper.dart';
import 'package:asher_app_customer/core/helpers/connection_checker.dart';
import 'package:asher_app_customer/core/helpers/dio_helper.dart';
import 'package:asher_app_customer/core/helpers/interceptors/auth_interceptor.dart';
import 'package:asher_app_customer/core/helpers/interceptors/language_interceptor.dart';


import 'package:shared_preferences/shared_preferences.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  // Registering the AppConfig as a singleton.
  if (!serviceLocator.isRegistered<AppConfig>()) {
    serviceLocator.registerLazySingleton<AppConfig>(() => AppConfig());
  }

  // Registering Dio as a singleton for making HTTP requests.
  if (!serviceLocator.isRegistered<Dio>()) {
    serviceLocator.registerLazySingleton(
      () => Dio(BaseOptions(baseUrl: Endpoints.baseUrl)),
    );
  }

  // Registering SharedPreferences.
  final sharedPreferences = await SharedPreferences.getInstance();
  if (!serviceLocator.isRegistered<SharedPreferences>()) {
    serviceLocator.registerLazySingleton<SharedPreferences>(
      () => sharedPreferences,
    );
  }

  // Registering CacheHelper.
  if (!serviceLocator.isRegistered<CacheHelper>()) {
    serviceLocator.registerLazySingleton<CacheHelper>(() => serviceLocator());
  }

  // Registering DioHelper.
  if (!serviceLocator.isRegistered<DioHelper>()) {
    serviceLocator.registerLazySingleton(
      () => DioHelper(serviceLocator(), serviceLocator()),
    );
  }

  // Registering interceptors.
  if (!serviceLocator.isRegistered<AuthInterceptor>()) {
    serviceLocator.registerLazySingleton(
      () => AuthInterceptor(serviceLocator()),
    );
  }

  if (!serviceLocator.isRegistered<LanguageInterceptor>()) {
    serviceLocator.registerLazySingleton(() => LanguageInterceptor());
  }

  // Registering Connectivity.
  if (!serviceLocator.isRegistered<Connectivity>()) {
    serviceLocator.registerLazySingleton(() => Connectivity());
  }

  // Registering ConnectionChecker.
  if (!serviceLocator.isRegistered<ConnectionChecker>()) {
    serviceLocator.registerLazySingleton<ConnectionChecker>(
      () => ConnectionCheckerConnectivity(),
    );
  }
}
