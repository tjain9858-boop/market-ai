
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:myapp/auth/bloc/auth_bloc.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthBloc authBloc;

  LoginBloc({required this.authBloc}) : super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());

      // In a real app, you'd have a repository to handle authentication.
      // For now, we'll simulate a network call and hardcode user roles.
      await Future.delayed(const Duration(seconds: 1));

      if (event.username == 'user' && event.password == 'password') {
        authBloc.add(LoggedIn(userRole: 'user'));
        emit(LoginSuccess(userRole: 'user'));
      } else if (event.username == 'admin' && event.password == 'password') {
        authBloc.add(LoggedIn(userRole: 'admin'));
        emit(LoginSuccess(userRole: 'admin'));
      } else {
        emit(const LoginFailure(error: 'Invalid credentials'));
      }
    });
  }
}
