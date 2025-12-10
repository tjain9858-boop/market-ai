
import 'package:flutter/material.dart';
import 'package:myapp/admin_app/dashboard/dashboard_page.dart';

class AdminAppShell extends StatelessWidget {
  const AdminAppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
      ),
      body: DashboardPage(),
    );
  }
}
