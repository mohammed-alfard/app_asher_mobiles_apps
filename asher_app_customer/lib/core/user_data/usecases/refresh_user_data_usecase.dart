import 'package:asher_app_customer/core/helpers/response_wrapper.dart';
import 'package:asher_app_customer/core/usecases/no_params_usecase.dart';
import 'package:asher_app_customer/core/user_data/models/app_user_model.dart';
import 'package:asher_app_customer/core/user_data/repo/user_data_repository.dart';

class RefreshUserDataUsecase
    implements NoParamsUsecase<Future<ResponseWrapper<AppUserModel>>> {
  final UserDataRepository _userDataRepository;

  RefreshUserDataUsecase(this._userDataRepository);

  @override
  Future<ResponseWrapper<AppUserModel>> call() async {
    return await _userDataRepository.refreshUserDataRepo();
  }
}
