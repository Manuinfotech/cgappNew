import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';
import '../widgets/application_timeline.dart';
import '../widgets/document_vault.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: const [
            ProfileHeader(),
            SizedBox(height: 24),
            ApplicationTimeline(),
            SizedBox(height: 24),
            DocumentVault(),
            SizedBox(height: 80), // Bottom padding
          ],
        ),
      ),
    );
  }
}
