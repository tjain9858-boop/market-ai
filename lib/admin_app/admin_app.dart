
import 'package:flutter/material.dart';
import 'package:myapp/admin_app/dashboard/dashboard_page.dart';

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: AdminDashboardPage(),
    );
  }
}
