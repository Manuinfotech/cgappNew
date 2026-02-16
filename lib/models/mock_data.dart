import 'college_model.dart';

class MockData {
  static final List<College> colleges = [
    College(
      id: '1',
      name: 'GHJK Engineering College',
      location: 'Lorem Ipsum, Dolor Amet',
      rating: 4.3,
      fees: '₹ 1,20,000 / Year',
      courses: ['B.Tech', 'M.Tech', 'MBA'],
      description: 'A premier institute for engineering and technology with excellent placement records.',
      imageUrl: 'https://picsum.photos/id/1/400/200',
      status: ApplicationStatus.notApplied,
      isSaved: true,
    ),
    College(
      id: '2',
      name: 'Bachelor of Technology',
      location: 'Lorem Ipsum, Dolor Amet',
      rating: 3.8,
      fees: '₹ 1,50,000 / Year',
      courses: ['B.Tech', 'B.Arch'],
      description: 'Focused on technical education and research.',
      imageUrl: 'https://picsum.photos/id/2/400/200',
      status: ApplicationStatus.pending,
    ),
    College(
      id: '3',
      name: 'City Commerce College',
      location: 'New York, USA',
      rating: 4.5,
      fees: '₹ 80,000 / Year',
      courses: ['B.Com', 'BBA', 'M.Com'],
      description: 'Top-tier commerce college with industry tie-ups.',
      imageUrl: 'https://picsum.photos/id/3/400/200',
      status: ApplicationStatus.accepted,
      isSaved: true,
    ),
    College(
      id: '4',
      name: 'State University',
      location: 'California, USA',
      rating: 4.1,
      fees: '₹ 2,00,000 / Year',
      courses: ['B.Sc', 'M.Sc', 'PhD'],
      description: 'A large public university with diverse courses.',
      imageUrl: 'https://picsum.photos/id/4/400/200',
      status: ApplicationStatus.rejected,
    ),
    College(
      id: '5',
      name: 'Medical Institute',
      location: 'London, UK',
      rating: 4.8,
      fees: '₹ 5,00,000 / Year',
      courses: ['MBBS', 'BDS', 'MD'],
      description: 'World-class medical education and hospital facilities.',
      imageUrl: 'https://picsum.photos/id/5/400/200',
      status: ApplicationStatus.notApplied,
    ),
  ];

  static final List<String> categories = [
    'Engineering',
    'Medical',
    'Management',
    'Commerce',
    'Arts',
    'Law',
  ];
}
