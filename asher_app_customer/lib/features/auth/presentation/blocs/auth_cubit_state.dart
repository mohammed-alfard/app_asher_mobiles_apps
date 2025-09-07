part of 'auth_cubit_cubit.dart';

sealed class AuthCubitState extends Equatable {
  const AuthCubitState();

  @override
  List<Object> get props => [];
}

final class AuthCubitInitial extends AuthCubitState {}


final class AuthSendingOtp extends AuthCubitState{}

final class AuthOtpSendSuccess extends AuthCubitState{}

final class AuthCheckingOtp extends AuthCubitState{}
