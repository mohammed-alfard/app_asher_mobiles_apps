import 'package:asher_app_customer/core/helpers/response_wrapper.dart';
import 'package:asher_app_customer/core/usecases/base_usecase.dart';
import 'package:asher_app_customer/core/user_data/models/complete_user_data_model.dart';
import 'package:asher_app_customer/core/user_data/repo/user_data_repository.dart';

class CompleteUserDataUsecase
    implements Usecase<CompleteUserDataModel, ResponseWrapper> {
  final UserDataRepository _userDataRepository;

  CompleteUserDataUsecase(this._userDataRepository);

  @override
  Future<ResponseWrapper> call(CompleteUserDataModel params) async {
    return await _userDataRepository.completeUserDataRepo(params);
  }
}
