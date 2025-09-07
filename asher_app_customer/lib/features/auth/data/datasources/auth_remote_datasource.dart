

import 'package:asher_app_customer/core/endpoints.dart';
import 'package:asher_app_customer/core/helpers/dio_helper.dart';
import 'package:dio/dio.dart';


abstract class AuthRemoteDatasource {
  Future<Response<dynamic>> getTermsAndConditions();
  Future<Response<dynamic>> login(
      String phone, String password, String deviceToken);
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final DioHelper _dioClient;

  const AuthRemoteDatasourceImpl(this._dioClient);

  @override
  Future<Response> getTermsAndConditions() {
    // TODO: implement getTermsAndConditions
    throw UnimplementedError();
  }

  @override
  Future<Response> login(
      String phone, String password, String deviceToken) async {
    return await _dioClient.postData(
      url: Endpoints.authenticate,
      data: FormData.fromMap({
        'phone': phone,
        'password': password,
        'device_token': deviceToken,
      }),
    );
  }
}
