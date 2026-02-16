import 'package:flutter/material.dart';

class ComparisonScreen extends StatelessWidget {
  const ComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compare Colleges'),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: DataTable(
            columnSpacing: 24,
            headingRowColor: WidgetStateProperty.all(Colors.grey[200]),
            columns: const [
              DataColumn(label: Text('Feature', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Harvard University', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Stanford University', style: TextStyle(fontWeight: FontWeight.bold))),
            ],
            rows: const [
              DataRow(cells: [
                DataCell(Text('Location')),
                DataCell(Text('Cambridge, MA')),
                DataCell(Text('Stanford, CA')),
              ]),
              DataRow(cells: [
                DataCell(Text('Ranking')),
                DataCell(Text('#1')),
                DataCell(Text('#2')),
              ]),
              DataRow(cells: [
                DataCell(Text('Avg Fees')),
                DataCell(Text('\$50,000/yr')),
                DataCell(Text('\$55,000/yr')),
              ]),
              DataRow(cells: [
                DataCell(Text('Avg Salary')),
                DataCell(Text('\$150,000')),
                DataCell(Text('\$160,000')),
              ]),
              DataRow(cells: [
                DataCell(Text('Student Ratio')),
                DataCell(Text('6:1')),
                DataCell(Text('5:1')),
              ]),
              DataRow(cells: [
                DataCell(Text('Acceptance Rate')),
                DataCell(Text('4%')),
                DataCell(Text('5%')),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
