import 'package:flutter/material.dart';
import '../data/movie_data.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showSolidAppBar = false;
  int _heroIndex = 0;

  final List<Movie> _heroMovies = MovieData.trending;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final show = _scrollController.offset > 200;
      if (show != _showSolidAppBar) {
        setState(() => _showSolidAppBar = show);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: _showSolidAppBar ? Colors.black : Colors.transparent,
        elevation: 0,
        title: _NetflixLogo(),
        actions: [
          IconButton(
            icon: const Icon(Icons.cast, color: Colors.white),
            onPressed: () {},
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: const Color(0xFF2070B5),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
      body: ListView(
        controller: _scrollController,
        padding: EdgeInsets.zero,
        children: [
          // Hero featured section
          _HeroSection(
            movies: _heroMovies,
            currentIndex: _heroIndex,
            onPageChanged: (i) => setState(() => _heroIndex = i),
          ),

          // Category tabs
          _CategoryTabs(),

          // Continue Watching
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(title: 'Continue Watching for You'),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: MovieData.continueWatching.length,
                  itemBuilder: (_, i) =>
                      MovieCardWide(movie: MovieData.continueWatching[i]),
                ),
              ),
            ],
          ),

          MovieRow(title: 'Trending Now', movies: MovieData.trending),
          MovieRow(title: 'New Releases', movies: MovieData.newReleases),
          MovieRow(
              title: 'Top 10 in Indonesia Today',
              movies: MovieData.allMovies.reversed.take(10).toList()),
          MovieRow(
              title: 'Sci-Fi & Fantasy',
              movies: MovieData.allMovies
                  .where((m) => m.genres.contains('Sci-Fi'))
                  .toList()),
          MovieRow(
              title: 'Crime & Thriller',
              movies: MovieData.allMovies
                  .where((m) =>
                      m.genres.contains('Crime') ||
                      m.genres.contains('Thriller'))
                  .toList()),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _NetflixLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Text(
      'NETFLIX',
      style: TextStyle(
        color: Color(0xFFE50914),
        fontSize: 22,
        fontWeight: FontWeight.w900,
        letterSpacing: 2,
      ),
    );
  }
}

class _HeroSection extends StatefulWidget {
  final List<Movie> movies;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;

  const _HeroSection({
    required this.movies,
    required this.currentIndex,
    required this.onPageChanged,
  });

  @override
  State<_HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<_HeroSection> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movies[widget.currentIndex];
    return SizedBox(
      height: 520,
      child: Stack(
        children: [
          // Background image with PageView
          PageView.builder(
            controller: _pageController,
            onPageChanged: widget.onPageChanged,
            itemCount: widget.movies.length,
            itemBuilder: (_, i) {
              return Image.network(
                widget.movies[i].backdropUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 520,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[900],
                  child:
                      const Icon(Icons.movie, color: Colors.white30, size: 80),
                ),
              );
            },
          ),

          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.3, 0.7, 1.0],
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.transparent,
                  Colors.black.withOpacity(0.6),
                  Colors.black,
                ],
              ),
            ),
          ),

          // Content
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    movie.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                      shadows: [
                        Shadow(color: Colors.black54, blurRadius: 10),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Genres
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 6,
                  children: movie.genres
                      .map((g) => Text(
                            g,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 12,
                            ),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 16),

                // Dot indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    widget.movies.length,
                    (i) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == widget.currentIndex ? 16 : 6,
                      height: 4,
                      decoration: BoxDecoration(
                        color: i == widget.currentIndex
                            ? Colors.white
                            : Colors.white30,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _HeroButton(
                      icon: Icons.add,
                      label: 'My List',
                      onTap: () {},
                    ),
                    _PlayButton(
                      onTap: () => Navigator.pushNamed(context, '/detail',
                          arguments: movie),
                    ),
                    _HeroButton(
                      icon: Icons.info_outline,
                      label: 'Info',
                      onTap: () => Navigator.pushNamed(context, '/detail',
                          arguments: movie),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  final VoidCallback onTap;

  const _PlayButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.play_arrow, color: Colors.black, size: 22),
            SizedBox(width: 4),
            Text(
              'Play',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _HeroButton(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _CategoryTabs extends StatefulWidget {
  @override
  State<_CategoryTabs> createState() => _CategoryTabsState();
}

class _CategoryTabsState extends State<_CategoryTabs> {
  int _selected = 0;
  final List<String> _tabs = ['TV Shows', 'Movies', 'My List'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _tabs.length,
        itemBuilder: (_, i) => GestureDetector(
          onTap: () => setState(() => _selected = i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(
                color: _selected == i ? Colors.white : Colors.white38,
              ),
              borderRadius: BorderRadius.circular(20),
              color: _selected == i ? Colors.white12 : Colors.transparent,
            ),
            child: Text(
              _tabs[i],
              style: TextStyle(
                color: _selected == i ? Colors.white : Colors.white70,
                fontSize: 13,
                fontWeight:
                    _selected == i ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
