import 'package:flutter/material.dart';
import 'package:cgapp_new/models/college_model.dart';
import 'package:cgapp_new/models/mock_data.dart';

class ComparisonScreen extends StatelessWidget {
  const ComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Pick first two colleges for comparison demo
    final college1 = MockData.colleges[0];
    final college2 = MockData.colleges[1];

    return Scaffold(
      appBar: AppBar(title: const Text("Compare Colleges")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Table(
              border: TableBorder.all(color: Colors.grey[300]!),
              columnWidths: const {
                0: FlexColumnWidth(1),
                1: FlexColumnWidth(1.5),
                2: FlexColumnWidth(1.5),
              },
              children: [
                _buildTableRow("Feature", college1.name, college2.name, isHeader: true),
                _buildTableRow("Location", college1.location, college2.location),
                _buildTableRow("Rating", college1.rating.toString(), college2.rating.toString()),
                _buildTableRow("Fees", college1.fees, college2.fees),
                _buildTableRow("Courses", "${college1.courses.length} Courses", "${college2.courses.length} Courses"),
                _buildTableRow("Type", "Private", "Public"), // Mock
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text("Apply A"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text("Apply B"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  TableRow _buildTableRow(String label, String val1, String val2, {bool isHeader = false}) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeader ? Colors.grey[200] : Colors.white,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(label, style: TextStyle(fontWeight: isHeader ? FontWeight.bold : FontWeight.normal)),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(val1, style: TextStyle(fontWeight: isHeader ? FontWeight.bold : FontWeight.normal)),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(val2, style: TextStyle(fontWeight: isHeader ? FontWeight.bold : FontWeight.normal)),
        ),
      ],
    );
  }
}
