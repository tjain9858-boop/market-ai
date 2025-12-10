
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AppStarted>((event, emit) {
      // In a real app, you'd check for a token or saved user session here.
      emit(AuthUnauthenticated());
    });

    on<LoggedIn>((event, emit) {
      emit(AuthAuthenticated(event.userRole));
    });

    on<LoggedOut>((event, emit) {
      emit(AuthUnauthenticated());
    });
  }
}
