enum ApplicationStatus { pending, accepted, rejected, notApplied }

class College {
  final String id;
  final String name;
  final String location;
  final double rating;
  final String fees;
  final List<String> courses;
  final String description;
  final String imageUrl;
  final ApplicationStatus status;
  final bool isSaved;

  College({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.fees,
    required this.courses,
    required this.description,
    required this.imageUrl,
    this.status = ApplicationStatus.notApplied,
    this.isSaved = false,
  });
}
