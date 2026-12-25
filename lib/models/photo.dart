class Photo {
  final String id;
  final String title;
  final String? description;
  final String imageUrl;
  final String imagePath;
  final DateTime createdAt;

  Photo({
    required this.id,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.imagePath,
    required this.createdAt,
  });
}