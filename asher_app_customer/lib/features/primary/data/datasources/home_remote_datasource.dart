// import 'package:aqar_com/src/core/endpoints.dart';
// import 'package:aqar_com/src/core/helpers/dio_helper.dart';
// import 'package:dio/dio.dart';
// import 'package:injectable/injectable.dart';

// abstract class HomeRemoteDataSource {
//   Future<Response<dynamic>> getHomeData();
//   Future<Response<dynamic>> getStories();
// }

// @LazySingleton(as: HomeRemoteDataSource)
// class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
//   final DioHelper _dioClient;

//   HomeRemoteDataSourceImpl(this._dioClient);

//   @override
//   Future<Response> getHomeData() async {
//     return await _dioClient.getData(url: EndPoints.home);
//   }

//   @override
//   Future<Response> getStories() async {
//     return await _dioClient.getData(url: EndPoints.stories);
//   }
// }
