import 'package:asher_app_customer/core/usecases/no_params_usecase.dart';
import 'package:asher_app_customer/core/user_data/repo/user_data_repository.dart';

class CheckTokenUsecase implements NoParamsUsecase<bool> {
  final UserDataRepository _authRepository;

  CheckTokenUsecase(this._authRepository);

  @override
  bool call() {
    return _authRepository.checkToken();
  }
}
