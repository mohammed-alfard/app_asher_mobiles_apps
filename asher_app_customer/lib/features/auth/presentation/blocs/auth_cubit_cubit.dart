import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'auth_cubit_state.dart';

class AuthCubitCubit extends Cubit<AuthCubitState> {
  AuthCubitCubit() : super(AuthCubitInitial());

  Future<void> sendOtpCubit() async {
    emit(AuthSendingOtp());
    await Future.delayed(const Duration(seconds: 2));

    emit(AuthOtpSendSuccess());
  }

  void initialState() {
    emit(AuthCubitInitial());
  }
}
