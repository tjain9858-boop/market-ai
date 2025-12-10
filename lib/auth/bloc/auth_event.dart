
part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class AppStarted extends AuthEvent {}

class LoggedIn extends AuthEvent {
  final String userRole;

  const LoggedIn({required this.userRole});

  @override
  List<Object> get props => [userRole];
}

class LoggedOut extends AuthEvent {}
