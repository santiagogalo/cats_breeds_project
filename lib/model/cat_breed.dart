class CatBreed {
  final String id;
  final String name;
  final String origin;
  final int intelligence;
  final String description;
  final int adaptability;
  final String lifeSpan;
  final String? imageUrl;

  CatBreed({
    required this.id,
    required this.name,
    required this.origin,
    required this.intelligence,
    required this.description,
    required this.adaptability,
    required this.lifeSpan,
    this.imageUrl,
  });

  factory CatBreed.fromJson(Map<String, dynamic> json) {
    return CatBreed(
      id: json['id'] ?? '',
      name: json['name'] ?? 'Unknown',
      origin: json['origin'] ?? 'Unknown',
      intelligence: json['intelligence'] ?? 0,
      description: json['description'] ?? 'No description available.',
      adaptability: json['adaptability'] ?? 0,
      lifeSpan: json['life_span'] ?? 'Unknown',
      imageUrl: json['image'] != null ? json['image']['url'] : null,
    );
  }
}
