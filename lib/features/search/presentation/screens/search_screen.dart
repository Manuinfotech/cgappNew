import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/filter_bottom_sheet.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final List<Map<String, dynamic>> _searchResults = [
    {
      'id': '1',
      'name': 'Harvard University',
      'location': 'Cambridge, MA',
      'rating': 4.9,
      'image': 'assets/images/College Details.png',
      'fees': '\$50,000/yr',
    },
    {
      'id': '2',
      'name': 'Stanford University',
      'location': 'Stanford, CA',
      'rating': 4.8,
      'image': 'assets/images/College Details.png',
      'fees': '\$55,000/yr',
    },
    {
      'id': '3',
      'name': 'MIT',
      'location': 'Cambridge, MA',
      'rating': 5.0,
      'image': 'assets/images/College Details.png',
      'fees': '\$52,000/yr',
    },
    {
      'id': '4',
      'name': 'Oxford University',
      'location': 'Oxford, UK',
      'rating': 4.7,
      'image': 'assets/images/College Details.png',
      'fees': '\$40,000/yr',
    },
    {
      'id': '5',
      'name': 'Cambridge University',
      'location': 'Cambridge, UK',
      'rating': 4.8,
      'image': 'assets/images/College Details.png',
      'fees': '\$42,000/yr',
    },
  ];

  void _openFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Colleges'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _searchResults.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final college = _searchResults[index];
          return InkWell(
            onTap: () {
              context.push('/college/${college['id']}');
            },
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                    child: Image.asset(
                      college['image'] as String,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 100,
                        height: 100,
                        color: Colors.grey[200],
                        child: const Icon(Icons.broken_image),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            college['name'] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            college['location'] as String,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.star, size: 14, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text(
                                    college['rating'].toString(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                college['fees'] as String,
                                style: TextStyle(
                                  color: AppTheme.secondaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openFilter,
        label: const Text('Filter'),
        icon: const Icon(Icons.filter_list),
        backgroundColor: AppTheme.secondaryColor,
      ),
    );
  }
}
