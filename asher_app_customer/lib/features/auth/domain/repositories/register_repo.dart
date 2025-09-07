// import 'dart:convert';
// import 'package:aqar_com/src/features/Auth/data/models/register_request_body.dart';
// import 'package:aqar_com/src/features/Auth/data/models/register_response_body.dart';
// import '../../../../core/networking/api_error_handler.dart';
// import '../../../../core/networking/api_result.dart';
// import '../../../../core/networking/api_service.dart';
// import '../../data/datasources/auth_local_datasource.dart';

// class RegisterRepo {
//   final ApiService _apiService;
//   final AuthLocalDatasource _authLocalDatasource;

//   RegisterRepo(this._apiService, this._authLocalDatasource);

//   Future<ApiResult<RegisterResponseBody>> register(
//       RegisterRequestBody RegisterRequestBody) async {
//     try {
//       final response = await _apiService.register(RegisterRequestBody);
//       // await _authLocalDatasource.saveUserToken(response.data.token);
//       // String toJson() {
//       //   return json.encode({
//       //     'id': response.data.id,
//       //     'name': response.data.name,
//       //     'email': response.data.email,
//       //     'phone': response.data.phone,
//       //     'whatsapp': response.data.whatsapp,
//       //     'code': response.data.code,
//       //     'image': response.data.image,
//       //     'is_verified': response.data.isVerified,
//       //     'is_nafath_verified': response.data.isNafathVerified,
//       //     'is_followed': response.data.isFollowed,
//       //     'is_authentic': response.data.isAuthentic,
//       //     'pending_authentication': response.data.pendingAuthentication,
//       //     'receive_messages': response.data.receiveMessages,
//       //     'receive_notification': response.data.receiveNotification,
//       //     'free_ads': response.data.freeAds,
//       //     'account_type_id': response.data.accountTypeId,
//       //     'account_type': response.data.accountType,
//       //     'identity_owner_name': response.data.identityOwnerName,
//       //     'identity_number': response.data.identityNumber,
//       //     'identity_image': response.data.identityImage,
//       //     'commercial_owner_name': response.data.commercialOwnerName,
//       //     'commercial_name': response.data.commercialName,
//       //     'commercial_number': response.data.commercialNumber,
//       //     'commercial_image': response.data.commercialImage,
//       //     'val_license': response.data.valLicense,
//       //     'can_story': response.data.canStory,
//       //     'city': response.data.city,
//       //     'subscription': response.data.subscription,
//       //   });
//       // }
//       //
//       // print(toJson());
//       // await _authLocalDatasource.saveUser(toJson());
//       return ApiResult.success(response);
//     } catch (errro) {
//       return ApiResult.failure(ErrorHandler.handle(errro));
//     }
//   }
// }
