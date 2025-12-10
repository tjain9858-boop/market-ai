
import 'package:flutter/material.dart';
import 'package:myapp/user_app/profile/profile_page.dart';

class UserAppShell extends StatelessWidget {
  const UserAppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User App'),
      ),
      body: ProfilePage(),
    );
  }
}
