
import 'package:flutter/material.dart';
import 'package:myapp/user_app/dashboard/dashboard_page.dart';

class UserApp extends StatelessWidget {
  const UserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: UserDashboardPage(),
    );
  }
}
