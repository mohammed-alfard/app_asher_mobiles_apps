import 'package:asher_app_customer/core/endpoints.dart';
import 'package:asher_app_customer/core/helpers/dio_helper.dart';
import 'package:asher_app_customer/core/user_data/models/complete_user_data_model.dart';
import 'package:asher_app_customer/core/user_data/models/refresh_token_model.dart';
import 'package:dio/dio.dart';

abstract class UserRemoteDatasource {
  Future<Response<dynamic>> sendApprovePoiliesAndTerms();
  Future<Response<dynamic>> getTermsAndConditions();
  Future<Response<dynamic>> getUserDataSource();
  Future<Response<dynamic>> refreshToke(RefreshTokenModel token);
  // Future<Response<dynamic>> updateAccount(UpdateAccountModel signUpEntity);
  // Future<Response<dynamic>> updateUserImage(
  //     PhotoPathsAndNameEntity image, Function(double)? onProgress);
  Future<Response> logout();
  Future<Response> deleteAccount(String password);
  Future<Response> completeUserSource(CompleteUserDataModel user);
}

class UserRemoteDatasourceImpl implements UserRemoteDatasource {
  final DioHelper _dioHelper;

  UserRemoteDatasourceImpl(this._dioHelper);
  @override
  Future<Response> getTermsAndConditions() {
    // TODO: implement getTermsAndConditions
    throw UnimplementedError();
  }

  @override
  Future<Response> deleteAccount(String password) {
    // TODO: implement deleteAccount
    throw UnimplementedError();
  }

  @override
  Future<Response> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<Response> sendApprovePoiliesAndTerms() async {
    return await _dioHelper.postData(
        url: Endpoints.agreeToTermsAndPoliciesBasedOnRoleAsync);
  }

  @override
  Future<Response> completeUserSource(CompleteUserDataModel user) async {
    return await _dioHelper.putData(
        url: Endpoints.completeUserDate, data: user.toJson());
  }

  @override
  Future<Response> getUserDataSource() async {
    return await _dioHelper.getData(url: Endpoints.getUserData);
  }

  @override
  Future<Response> refreshToke(RefreshTokenModel token) async {
    return await _dioHelper.postData(url: Endpoints.refreshToken,data: token.toJson());
  }
}
