import 'package:asher_app_customer/core/helpers/response_wrapper.dart';
import 'package:asher_app_customer/core/usecases/no_params_usecase.dart';
import 'package:asher_app_customer/core/user_data/models/app_user_model.dart';
import 'package:asher_app_customer/core/user_data/repo/user_data_repository.dart';

class GetUserDataUsecase
    implements NoParamsUsecase<ResponseWrapper<AppUserModel>> {
  final UserDataRepository _userDataRepository;

  GetUserDataUsecase(this._userDataRepository);

  @override
  ResponseWrapper<AppUserModel> call() {
    return _userDataRepository.getUserData();
  }
}
