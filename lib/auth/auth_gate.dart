
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/auth/auth_cubit.dart';
import 'package:myapp/auth/auth_state.dart';
import 'package:myapp/auth/login_page.dart';
import 'package:myapp/user_app/user_app.dart';
import 'package:myapp/admin_app/admin_app.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthSuccess) {
          if (state.userRole == 'admin') {
            return const AdminApp();
          } else {
            return const UserApp();
          }
        } else {
          return const LoginPage();
        }
      },
    );
  }
}
