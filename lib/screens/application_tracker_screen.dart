import 'package:flutter/material.dart';
import 'package:cgapp_new/models/college_model.dart';
import 'package:cgapp_new/models/mock_data.dart';

class ApplicationTrackerScreen extends StatelessWidget {
  const ApplicationTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final applications = MockData.colleges.where((c) => c.status != ApplicationStatus.notApplied).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("My Applications")),
      body: applications.isEmpty
          ? const Center(child: Text("No applications yet."))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: applications.length,
              itemBuilder: (context, index) {
                final college = applications[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              college.name,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            _buildStatusBadge(college.status),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text("Applied on: 12th Oct 2023", style: TextStyle(color: Colors.grey[600])), // Mock date
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: _getProgress(college.status),
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation<Color>(_getColor(college.status)),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _getStatusText(college.status),
                          style: TextStyle(color: _getColor(college.status), fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildStatusBadge(ApplicationStatus status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getColor(status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _getColor(status)),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(color: _getColor(status), fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }

  double _getProgress(ApplicationStatus status) {
    switch (status) {
      case ApplicationStatus.pending:
        return 0.5;
      case ApplicationStatus.accepted:
        return 1.0;
      case ApplicationStatus.rejected:
        return 1.0;
      default:
        return 0.0;
    }
  }

  Color _getColor(ApplicationStatus status) {
    switch (status) {
      case ApplicationStatus.pending:
        return Colors.orange;
      case ApplicationStatus.accepted:
        return Colors.green;
      case ApplicationStatus.rejected:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(ApplicationStatus status) {
    switch (status) {
      case ApplicationStatus.pending:
        return "Application Under Review";
      case ApplicationStatus.accepted:
        return "Congratulations! You are accepted.";
      case ApplicationStatus.rejected:
        return "Application Rejected.";
      default:
        return "";
    }
  }
}
