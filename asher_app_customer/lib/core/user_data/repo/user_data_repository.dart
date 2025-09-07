import 'package:asher_app_customer/core/user_data/models/app_user_token_model.dart';
import 'package:asher_app_customer/core/user_data/source/user_remote_datasource.dart';
import 'package:dio/dio.dart';
import 'package:asher_app_customer/core/failures/failures.dart';
import 'package:asher_app_customer/core/helpers/dio_helper.dart';
import 'package:asher_app_customer/core/helpers/response_wrapper.dart';
import 'package:asher_app_customer/core/user_data/models/complete_user_data_model.dart';
import 'package:asher_app_customer/core/user_data/models/refresh_token_model.dart';
import 'package:asher_app_customer/core/user_data/source/user_local_datasource.dart';

import 'package:asher_app_customer/core/user_data/models/app_user_model.dart';


abstract class UserDataRepository {
  ResponseWrapper<AppUserModel> getUserData();
  Future<ResponseWrapper<AppUserModel>> refreshUserDataRepo();
  Future<ResponseWrapper> sendApprovePoilciesAndTermsRepo();
  Future<ResponseWrapper> completeUserDataRepo(CompleteUserDataModel user);
  bool checkToken();
  Future<ResponseWrapper> logout();
  Future<ResponseWrapper> refreshUserTokenRepo(RefreshTokenModel token);
}

class UserDataRepositoryImpl implements UserDataRepository {
  final UserLocalDatasource _userLocalDatasource;
  final UserRemoteDatasource _userRemoteDatasource;

  UserDataRepositoryImpl(this._userLocalDatasource, this._userRemoteDatasource);
  @override
  ResponseWrapper<AppUserModel> getUserData() {
    try {
      final result = _userLocalDatasource.getUser();

      final userDataFromJson = AppUserModel.fromJson(result ?? '');

      return ResponseWrapper.fromSuccess(
        data: result == null ? null : userDataFromJson,
      );
    } catch (e) {
      return ResponseWrapper.fromError(Failure());
    }
  }

  @override
  Future<ResponseWrapper<AppUserModel>> refreshUserDataRepo() async {
    try {
      final result = await _userRemoteDatasource.getUserDataSource();

      // Check if the response code is 200, if not handle error.
      if (result.data['code'] != 200) {
        return ResponseWrapper.fromError(
          Failure(message: result.data['message']),
        );
      }

      final resultData = result.data['data'];

      final userData = AppUserModel.fromMap(resultData);

      await _userLocalDatasource.saveUser(userData.toJson());

      return ResponseWrapper.fromResponse(result, userData);
    } catch (e) {
      // Handling DioException
      if (e is DioException) {
        String errorMessage = "An error occurred";

        // Check if the response contains data and extract a specific message
        if (e.response != null && e.response?.data != null) {
          // If the response data has a message field
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else {
          // If no response, just get the default error message
          errorMessage = e.message ?? errorMessage;
        }

        // Return a failure response with the error message
        return ResponseWrapper.fromError(Failure(message: errorMessage));
      } else {
        // If it's not a DioException, return a general failure message
        return ResponseWrapper.fromError(Failure(message: e.toString()));
      }
    }
  }

  @override
  Future<ResponseWrapper> sendApprovePoilciesAndTermsRepo() async {
    try {
      final result = await _userRemoteDatasource.sendApprovePoiliesAndTerms();
      if (result.data['code'] != 200) {
        return ResponseWrapper.fromError(
          Failure(message: result.data['message']),
        );
      }
      final updateUserData = _userLocalDatasource.getUser();
      final userDataFromJson = AppUserModel.fromJson(updateUserData ?? '');
      userDataFromJson.userAgreementTermsAndPolicies = true;
      await _userLocalDatasource.saveUser(userDataFromJson.toJson());
      return ResponseWrapper.fromSuccess();
    } catch (e) {
      return ResponseWrapper.fromError(Failure(message: e.toString()));
    }
  }

  @override
  Future<ResponseWrapper> completeUserDataRepo(
    CompleteUserDataModel user,
  ) async {
    try {
      final response = await _userRemoteDatasource.completeUserSource(user);

      if (response.data['code'] != 200) {
        return ResponseWrapper.fromError(response.data['message']);
      }

      return ResponseWrapper.fromSuccess(message: response.data['message']);
    } on DioException catch (dex) {
      final responseData = dex.response?.data;
      final errorMessage = (responseData is Map<String, dynamic>)
          ? responseData['message'] as String?
          : null;

      final error = DioHelper.handlingDioFailures(
        dioException: dex,
        response: dex.response,
        message: errorMessage ?? "",
      );
      throw Failure(message: error);
    } catch (e) {
      rethrow;
    }
  }

  @override
  bool checkToken() {
    // Retrieve the saved token from local storage (this is a mock; replace with your actual local storage method)
    final savedTokenMap = _userLocalDatasource.getUserToken();

    if (savedTokenMap == null) {
      // Token does not exist
      return false;
    }

    // Retrieve the expiration date (if exists)
    String? expirationString = savedTokenMap.expiration.toString();
    if (expirationString.isEmpty) {
      // No expiration found, the token might be considered expired or invalid
      return false;
    }

    // Convert the expiration string to DateTime
    DateTime expirationDate = DateTime.parse(expirationString);

    // Check if the token is expired
    DateTime currentDate = DateTime.now();

    // If the expiration date is in the future, the token is valid
    return expirationDate.isAfter(currentDate);
  }

  @override
  Future<ResponseWrapper> refreshUserTokenRepo(RefreshTokenModel token) async {
    try {
      final response = await _userRemoteDatasource.refreshToke(token);

      if (response.data['code'] != 200) {
        return ResponseWrapper.fromError(response.data['message']);
      }
      final resultData = response.data['data'];

      final userToken = AppUserTokenModel.fromJson(resultData);

      await _userLocalDatasource.saveUserToken(userToken.toJson());
      return ResponseWrapper.fromSuccess(message: response.data['message']);
    } on DioException catch (dex) {
      final responseData = dex.response?.data;
      final errorMessage = (responseData is Map<String, dynamic>)
          ? responseData['message'] as String?
          : null;

      final error = DioHelper.handlingDioFailures(
        dioException: dex,
        response: dex.response,
        message: errorMessage ?? "",
      );
      throw Failure(message: error);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ResponseWrapper> logout() async {
    try {
      await _userLocalDatasource.deleteUserToken();
      await _userLocalDatasource.deleteUser();
      return ResponseWrapper.fromSuccess();
    } catch (e) {
      return ResponseWrapper.fromError(Failure());
    }
  }
}
