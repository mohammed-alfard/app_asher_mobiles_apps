part of 'home_cubit.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeInitial extends HomeState {}

final class HomeLoading extends HomeState {}

final class HomeLoaded extends HomeState {
    final List<PageViewPhotosModel> pageViewPhotosModel;
    final double currentPage;

    HomeLoaded(this.pageViewPhotosModel, this.currentPage);
}

final class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

}
