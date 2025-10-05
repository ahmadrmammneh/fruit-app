part of 'signup_cubit.dart';

@immutable
sealed class SignupState {}

final class SignupInitial extends SignupState {}

final class SignupLoading extends SignupState {}

final class SignupSucces extends SignupState {
  final UserEntity userEntity;

  SignupSucces({required this.userEntity});
}

final class SignupFaliure extends SignupState {
  final String message;

  SignupFaliure({required this.message});
}
