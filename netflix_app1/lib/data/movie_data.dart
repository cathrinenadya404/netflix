import '../models/movie.dart';

class MovieData {
  static const List<Movie> allMovies = [
    Movie(
      id: 1,
      title: 'Stranger Things',
      backdropUrl:
          'https://image.tmdb.org/t/p/w1280/56v2KjBlU4XaOv9rVYEQypROD7P.jpg',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/49WJfeN0moxb9IPfGn8AIqMGskD.jpg',
      overview:
          'When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces, and one strange little girl.',
      rating: 8.7,
      year: '2022',
      duration: '4 Seasons',
      genres: ['Sci-Fi', 'Horror', 'Drama'],
      isTrending: true,
      trailerUrl: 'https://www.youtube.com/watch?v=b9EkMc79ZSU',
    ),
    Movie(
      id: 2,
      title: 'The Crown',
      backdropUrl:
          'https://media.themoviedb.org/t/p/w1066_and_h600_face/8VXhcrl5z2I1zEU9X3pkkNrZlD.jpg',
      posterUrl:
          'https://media.themoviedb.org/t/p/w600_and_h900_face/1M876KPjulVwppEpldhdc8V4o68.jpg',
      overview:
          'Follows the political rivalries and romance of Queen Elizabeth II\'s reign and the events that shaped the second half of the 20th century.',
      rating: 8.6,
      year: '2022',
      duration: '6 Seasons',
      genres: ['Drama', 'History'],
      isTrending: true,
      trailerUrl: 'https://www.youtube.com/watch?v=JWtnJjn6ng0',
    ),
    Movie(
      id: 3,
      title: 'Wednesday',
      backdropUrl:
          'https://image.tmdb.org/t/p/w1280/iHSwvRVsRyxpX7FE7GbviaDvgGZ.jpg',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/9PFonBhy4cQy7Jz20NpMygczOkv.jpg',
      overview:
          'Follows Wednesday Addams\' years as a student at Nevermore Academy, where she attempts to master her emerging psychic ability.',
      rating: 8.1,
      year: '2022',
      duration: '1 Season',
      genres: ['Comedy', 'Fantasy', 'Horror'],
      isNew: true,
      isTrending: true,
      trailerUrl: 'https://www.youtube.com/watch?v=03u4xyj0TH4',
    ),
    Movie(
      id: 4,
      title: 'Squid Game',
      backdropUrl:
          'https://image.tmdb.org/t/p/w1280/qw3J9cNeLioOLoR68WX7z79aCdK.jpg',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/dDlEmu3EZ0Pgg93K2SVNLCjCSvE.jpg',
      overview:
          'Hundreds of cash-strapped players accept a strange invitation to compete in children\'s games. A tempting prize awaits, but with deadly high stakes.',
      rating: 8.0,
      year: '2021',
      duration: '2 Seasons',
      genres: ['Thriller', 'Drama', 'Action'],
      isTrending: true,
      trailerUrl: 'https://www.youtube.com/watch?v=oqxAJKy0ii4',
    ),
    Movie(
      id: 5,
      title: 'Ozark',
      backdropUrl:
          'https://media.themoviedb.org/t/p/w1066_and_h600_face/aatG9iVAUL7U7OyFEmupESpOrD2.jpg',
      posterUrl:
          'https://media.themoviedb.org/t/p/w600_and_h900_face/pCGyPVrI9Fzw6rE1Pvi4BIXF6ET.jpg',
      overview:
          'A financial advisor drags his family from Chicago to the Missouri Ozarks, where he must launder money for a dangerous drug cartel.',
      rating: 8.4,
      year: '2022',
      duration: '4 Seasons',
      genres: ['Drama', 'Crime', 'Thriller'],
      trailerUrl: 'https://www.youtube.com/watch?v=5hAXVqrljbs',
    ),
    Movie(
      id: 6,
      title: 'Money Heist',
      backdropUrl:
          'https://image.tmdb.org/t/p/w1280/8qFPanAMwAahyqwzGTp35mxFcgS.jpg',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/MoEKaPFHABtA1xKoOteirGaHl1.jpg',
      overview:
          'Eight thieves take hostages and lock themselves in the Royal Mint of Spain as a criminal mastermind manipulates the police to carry out his plan.',
      rating: 8.2,
      year: '2021',
      duration: '5 Parts',
      genres: ['Action', 'Crime', 'Drama'],
      trailerUrl: 'https://www.youtube.com/watch?v=_InqQJRqGW4',
    ),
    Movie(
      id: 7,
      title: 'Dark',
      backdropUrl:
          'https://media.themoviedb.org/t/p/w600_and_h900_face/apbrbWs8M9lyOpJYU5WXrpFbk1Z.jpg',
      posterUrl:
          'https://media.themoviedb.org/t/p/w600_and_h900_face/apbrbWs8M9lyOpJYU5WXrpFbk1Z.jpg',
      overview:
          'A missing child sets four families on a frantic hunt for answers as they unearth a sinister time travel conspiracy spanning several generations.',
      rating: 8.8,
      year: '2020',
      duration: '3 Seasons',
      genres: ['Sci-Fi', 'Mystery', 'Thriller'],
      trailerUrl: 'https://www.youtube.com/watch?v=cq2iTHoLrt0',
    ),
    Movie(
      id: 8,
      title: 'Bridgerton',
      backdropUrl:
          'https://media.themoviedb.org/t/p/w1066_and_h600_face/6umsRLI7t0ydFwCl0JNEIO0q2LH.jpg',
      posterUrl:
          'https://media.themoviedb.org/t/p/w600_and_h900_face/uXTg565ahu9RwonCX1V2Hex1NU6.jpg',
      overview:
          'The eight close-knit siblings of the Bridgerton family look for love and happiness in London high society.',
      rating: 7.3,
      year: '2023',
      duration: '3 Seasons',
      genres: ['Drama', 'Romance', 'History'],
      isNew: true,
      trailerUrl: 'https://www.youtube.com/watch?v=IqaXNwAzSmQ',
    ),
    Movie(
      id: 9,
      title: 'The Witcher',
      backdropUrl:
          'https://image.tmdb.org/t/p/w1280/jBJWaqoSCiARWtfV0GlqHrcdidd.jpg',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/7vjaCdMw15FEbXyLQTVa04URsPm.jpg',
      overview:
          'Geralt of Rivia, a solitary monster hunter, struggles to find his place in a world where people often prove more wicked than beasts.',
      rating: 8.2,
      year: '2021',
      duration: '3 Seasons',
      genres: ['Fantasy', 'Action', 'Adventure'],
      trailerUrl: 'https://www.youtube.com/watch?v=ndl1W4ltcmg',
    ),
    Movie(
      id: 10,
      title: 'Narcos',
      backdropUrl:
          'https://media.themoviedb.org/t/p/w1066_and_h600_face/y9ekzkPFmWSqUU3Kj0wHmYUM8qu.jpg',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/rTmal9fDbwh5F0waol2hq35U4ah.jpg',
      overview:
          'A chronicled look at the criminal exploits of Colombian drug lord Pablo Escobar, as well as the many other drug kingpins who plagued the world.',
      rating: 8.8,
      year: '2017',
      duration: '3 Seasons',
      genres: ['Crime', 'Drama', 'Biography'],
      trailerUrl: 'https://www.youtube.com/watch?v=RNWAKZzgbp4',
    ),
    Movie(
      id: 11,
      title: 'Black Mirror',
      backdropUrl:
          'https://media.themoviedb.org/t/p/w1066_and_h600_face/dg3OindVAGZBjlT3xYKqIAdukPL.jpg',
      posterUrl:
          'https://image.tmdb.org/t/p/w500/7PRddO7z7mcPi21nZTCMGShAyy1.jpg',
      overview:
          'An anthology series exploring a twisted, high-tech multiverse where humanity\'s greatest innovations and darkest instincts collide.',
      rating: 8.8,
      year: '2023',
      duration: '6 Seasons',
      genres: ['Sci-Fi', 'Thriller', 'Drama'],
      isNew: true,
      trailerUrl: 'https://www.youtube.com/watch?v=V0XOApF5nLU',
    ),
    Movie(
      id: 12,
      title: 'The Umbrella Academy',
      backdropUrl:
          'https://media.themoviedb.org/t/p/w1066_and_h600_face/gHJhN9AJV4PmJ7YpLFa9ldDWuG8.jpg',
      posterUrl:
          'https://media.themoviedb.org/t/p/w600_and_h900_face/qhcwrnnCnN8NE1N6XXKHFmveJR9.jpg',
      overview:
          'A dysfunctional family of superheroes comes together to solve the mystery of their father\'s death, the threat of the apocalypse.',
      rating: 7.9,
      year: '2022',
      duration: '3 Seasons',
      genres: ['Sci-Fi', 'Action', 'Comedy'],
      trailerUrl: 'https://www.youtube.com/watch?v=0DAmWHxeoKw',
    ),
  ];

  static List<Movie> get trending =>
      allMovies.where((m) => m.isTrending).toList();

  static List<Movie> get newReleases =>
      allMovies.where((m) => m.isNew).toList();

  static List<Movie> get continueWatching =>
      [allMovies[4], allMovies[6], allMovies[9]];

  static List<Movie> search(String query) {
    if (query.isEmpty) return [];
    final q = query.toLowerCase();
    return allMovies
        .where((m) =>
            m.title.toLowerCase().contains(q) ||
            m.genres.any((g) => g.toLowerCase().contains(q)) ||
            m.overview.toLowerCase().contains(q))
        .toList();
  }

  static const List<String> categories = [
    'Action',
    'Comedy',
    'Drama',
    'Sci-Fi',
    'Horror',
    'Thriller',
    'Romance',
    'Crime',
    'Fantasy',
    'Mystery',
  ];
}
