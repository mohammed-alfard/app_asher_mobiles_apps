// import 'package:aqar_com/src/core/helpers/response_wrapper.dart';
// import 'package:aqar_com/src/core/usecases/base_use_case.dart';
// import 'package:aqar_com/src/core/usecases/no_use_case_param.dart';
// import 'package:injectable/injectable.dart';
// import '../entities/story.dart';
// import '../repositories/home_repository.dart';

// @lazySingleton
// class GetStoriesUsecase
//     implements
//         BaseUseCase<NoUseCaseParam, Future<ResponseWrapper<List<Story>>>> {
//   final HomeRepository _homeRepository;

//   const GetStoriesUsecase(this._homeRepository);

//   @override
//   Future<ResponseWrapper<List<Story>>> call(NoUseCaseParam input) async {
//     return await _homeRepository.getHomeStories();
//   }
// }
