class Movie {
  final String name;
  final String image;
  final String summary;
  final double rating;

  Movie({
    required this.name,
    required this.image,
    required this.summary,
    required this.rating,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      name: json['show']['name'] ?? '',
      image: json['show']['image']?['medium'] ?? '',
      summary: json['show']['summary'] ?? '',
      rating: (json['show']['rating']?['average'] ?? 0).toDouble(),
    );
  }
}
