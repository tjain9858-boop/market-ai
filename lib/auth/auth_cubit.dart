
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/auth/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> login(String username, String password) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));
    if (username == 'admin' && password == 'admin') {
      emit(const AuthSuccess('admin'));
    } else if (username == 'user' && password == 'user') {
      emit(const AuthSuccess('user'));
    } else {
      emit(const AuthFailure('Invalid credentials'));
    }
  }

  Future<void> logout() async {
    emit(AuthInitial());
  }
}
