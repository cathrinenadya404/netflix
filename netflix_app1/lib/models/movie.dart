class Movie {
  final int id;
  final String title;
  final String backdropUrl;
  final String posterUrl;
  final String overview;
  final double rating;
  final String year;
  final String duration;
  final List<String> genres;
  final bool isNew;
  final bool isTrending;
  final String? trailerUrl; // YouTube trailer link

  const Movie({
    required this.id,
    required this.title,
    required this.backdropUrl,
    required this.posterUrl,
    required this.overview,
    required this.rating,
    required this.year,
    required this.duration,
    required this.genres,
    this.isNew = false,
    this.isTrending = false,
    this.trailerUrl,
  });
}
