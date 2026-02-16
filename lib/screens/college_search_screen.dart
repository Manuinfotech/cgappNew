import 'package:flutter/material.dart';
import 'package:cgapp_new/models/college_model.dart';
import 'package:cgapp_new/models/mock_data.dart';
import 'package:cgapp_new/screens/college_details_screen.dart';

class CollegeSearchScreen extends StatefulWidget {
  const CollegeSearchScreen({super.key});

  @override
  State<CollegeSearchScreen> createState() => _CollegeSearchScreenState();
}

class _CollegeSearchScreenState extends State<CollegeSearchScreen> {
  String _searchQuery = "";
  List<College> _filteredColleges = [];

  @override
  void initState() {
    super.initState();
    _filteredColleges = MockData.colleges;
  }

  void _filterColleges(String query) {
    setState(() {
      _searchQuery = query;
      _filteredColleges = MockData.colleges.where((college) {
        return college.name.toLowerCase().contains(query.toLowerCase()) ||
            college.location.toLowerCase().contains(query.toLowerCase()) ||
            college.courses.any((course) => course.toLowerCase().contains(query.toLowerCase()));
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Find Colleges"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: _filterColleges,
              decoration: InputDecoration(
                hintText: "Search by name, location, or course",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () {
                    // Show filter dialog
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => const FilterBottomSheet(),
                    );
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredColleges.length,
              itemBuilder: (context, index) {
                final college = _filteredColleges[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Image.network(
                      college.imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(width: 60, height: 60, color: Colors.grey),
                    ),
                    title: Text(college.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(college.location),
                        Text(college.fees, style: const TextStyle(color: Colors.green)),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CollegeDetailsScreen(college: college),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Filters", style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 20),
          const Text("Location"),
          Wrap(
            spacing: 8,
            children: ["New York", "California", "London", "India"]
                .map((e) => Chip(label: Text(e)))
                .toList(),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Apply Filters"),
            ),
          ),
        ],
      ),
    );
  }
}
