// import 'package:aqar_com/src/core/failures/failure.dart';
// import 'package:aqar_com/src/core/helpers/response_wrapper.dart';
// import 'package:aqar_com/src/features/Home/domain/entities/story.dart';
// import 'package:aqar_com/src/features/Home/domain/repositories/home_repository.dart';
// import 'package:injectable/injectable.dart';
// import '../datasources/home_remote_datasource.dart';
// import '../models/home_data_model.dart';
// import '../models/story_model.dart';

// @LazySingleton(as: HomeRepository)
// class HomeRepositoryImpl extends HomeRepository {
//   final HomeRemoteDataSource _homeRemoteDataSource;

//   HomeRepositoryImpl(this._homeRemoteDataSource);

//   @override
//   Future<ResponseWrapper<HomeDataModel>> getHomeData() async {
//     try {
//       final result = await _homeRemoteDataSource.getHomeData();
//       final data = HomeDataModel.fromMap(result.data['data']);
//       return ResponseWrapper.fromResponse(result, data);
//     } catch (e) {
//       return ResponseWrapper.fromError(Failure());
//     }
//   }

//   @override
//   Future<ResponseWrapper<List<Story>>> getHomeStories() async {
//     try {
//       final result = await _homeRemoteDataSource.getStories();
//       final List<Story> data =
//           (result.data['data'] as List<dynamic>).map((e) => StoryModel.fromMap(e)).toList();
//       return ResponseWrapper.fromResponse(result, data);
//     } catch (e) {
//       return ResponseWrapper.fromError(Failure());
//     }
//   }
// }
