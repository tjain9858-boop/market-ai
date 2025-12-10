
part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthAuthenticated extends AuthState {
  final String userRole;

  const AuthAuthenticated(this.userRole);

  @override
  List<Object> get props => [userRole];
}

class AuthUnauthenticated extends AuthState {}
