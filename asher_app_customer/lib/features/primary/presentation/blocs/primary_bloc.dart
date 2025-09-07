
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'primary_event.dart';
part 'primary_state.dart';

class PrimaryBloc extends Bloc<PrimaryEvent, PrimaryState> {
  PrimaryBloc() : super(PrimaryInitial(tabIndex: 0)) {
    on<PrimaryEvent>((event, emit) {
      if(event is TabChangeEvent){
        emit(PrimaryInitial(tabIndex: event.tabIndex));
      }
    });
  }
}
