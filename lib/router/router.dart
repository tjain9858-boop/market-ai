
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/auth/bloc/auth_bloc.dart';
import 'package:myapp/auth/login_page.dart';
import 'package:myapp/user_app/user_app_shell.dart';
import 'package:myapp/admin_app/admin_app_shell.dart';
import 'package:myapp/router/go_router_refresh_stream.dart';

GoRouter createRouter(BuildContext context) {
  final authBloc = BlocProvider.of<AuthBloc>(context);

  return GoRouter(
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const LoginPage();
        },
        routes: <RouteBase>[
          GoRoute(
            path: 'user',
            builder: (BuildContext context, GoRouterState state) {
              return const UserAppShell();
            },
          ),
          GoRoute(
            path: 'admin',
            builder: (BuildContext context, GoRouterState state) {
              return const AdminAppShell();
            },
          ),
        ],
      ),
    ],
    redirect: (BuildContext context, GoRouterState state) {
      final authState = authBloc.state;
      final bool loggingIn = state.matchedLocation == '/';

      if (authState is AuthUnauthenticated && !loggingIn) {
        return '/';
      }

      if (authState is AuthAuthenticated && loggingIn) {
        if (authState.userRole == 'admin') {
          return '/admin';
        }
        return '/user';
      }

      return null;
    },
  );
}
