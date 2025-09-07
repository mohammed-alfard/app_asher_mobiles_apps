
// import 'package:aqar_com_v3/core/helpers/response_wrapper.dart';
// import 'package:aqar_com_v3/features/Auth/domain/repositories/auth_repository.dart';

// import '../datasources/auth_local_datasource.dart';
// import '../datasources/auth_remote_datasource.dart';
// import '../models/app_user_model.dart';

// class AuthRepositoryImpl implements AuthRepository {
//   final AuthRemoteDatasource _authRemoteDatasource;
//   final AuthLocalDatasource _authLocalDatasource;

//   const AuthRepositoryImpl(
//       this._authRemoteDatasource, this._authLocalDatasource);

//   @override
//   Future<ResponseWrapper<AppUserModel>> login(String phone, String password) async {
//     try {
//       final result = await _authRemoteDatasource.login(
//           phone, password, _authLocalDatasource.getDeviceToken() ?? '');
//       final resultData = result.data['data'];
//       final user = AppUserModel.fromMap(resultData);
//       await _authLocalDatasource.saveUserToken(resultData['token']);

//       ///////////////////////////////////////////////
//       await _authLocalDatasource.saveUser(user.toJson());
//       //////////////////////////////////////////////////
//       return ResponseWrapper.fromResponse(result, user);
//     } catch (e) {
//       return ResponseWrapper.fromError(Failure());
//     }
//   }

//   @override
//   Future<ResponseWrapper<AppUser?>> loadUser() async {
//     try {
//       final result = await _authLocalDatasource.getUser();
//       return ResponseWrapper.fromSuccess(
//           data: result == null ? null : AppUserModel.fromJson(result));

//     } catch (e) {
//       return ResponseWrapper.fromError(Failure());
//     }
//   }

//   @override
//   Future<ResponseWrapper<Unit>> logout() async {
//     try {
//       await _authLocalDatasource.deleteUserToken();
//       await _authLocalDatasource.deleteUser();
//       return ResponseWrapper.fromSuccess(data: unit);
//     } catch (e) {
//       return ResponseWrapper.fromError(Failure());
//     }
//   }
// }
