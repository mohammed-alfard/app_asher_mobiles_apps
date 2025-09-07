import 'package:asher_app_customer/core/helpers/response_wrapper.dart';
import 'package:asher_app_customer/core/usecases/no_params_usecase.dart';
import 'package:asher_app_customer/core/user_data/repo/user_data_repository.dart';

class SendApprovePoilciesTermsUsecase
    implements NoParamsUsecase<Future<ResponseWrapper>> {
  final UserDataRepository _userDataRepository;

  SendApprovePoilciesTermsUsecase(this._userDataRepository);
  @override
  Future<ResponseWrapper> call() async {
    return await _userDataRepository.sendApprovePoilciesAndTermsRepo();
  }
}
