import 'package:asher_app_customer/features/home/data/models/PageViewPhotosModel.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  List<PageViewPhotosModel> photos = [];
  HomeCubit() : super(HomeInitial())
;
  void loadHomeData() async {
    emit(HomeLoading());
    try {
      // Simulate data fetching
      await Future.delayed(const Duration(seconds: 2));
      photos = [
              PageViewPhotosModel(
          imageText: "سلطة",
          imageUrl: "https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?auto=compress&w=800&q=80",
        ),
  
        PageViewPhotosModel(
          imageText: "بيتزا",
          imageUrl: "https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg?auto=compress&w=800&q=80",
        ),
        PageViewPhotosModel(
          imageText: "دجاج مشوي",
          imageUrl: "https://images.pexels.com/photos/461382/pexels-photo-461382.jpeg?auto=compress&w=800&q=80",
        ),
  
        PageViewPhotosModel(
          imageText: "عصائر",
          imageUrl: "https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg?auto=compress&w=800&q=80",
        ),
              PageViewPhotosModel(
          imageText: "برجر",
          imageUrl: "https://images.pexels.com/photos/1639566/pexels-photo-1639566.jpeg?auto=compress&w=800&q=80",
        ),
      ];
      emit(HomeLoaded(photos, 200));
    } catch (e) {
      emit(HomeError("Failed to load data"));
    }
  }



  void scrollSlideOffers(double currentPage) {
    emit(HomeLoaded(photos, currentPage));
  }
}
