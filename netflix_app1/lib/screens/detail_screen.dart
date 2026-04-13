import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/movie.dart';
import '../data/movie_data.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _inMyList = false;
  bool _liked = false;
  int _selectedTab = 0; // 0=Episodes, 1=Trailers, 2=More Like This

  Future<void> _launchTrailer(BuildContext context, Movie movie) async {
    final url = movie.trailerUrl;
    if (url == null || url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No trailer available for this title.'),
          backgroundColor: Color(0xFF1A1A1A),
        ),
      );
      return;
    }
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open trailer.'),
            backgroundColor: Color(0xFF1A1A1A),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final movie = ModalRoute.of(context)!.settings.arguments as Movie;
    final similar = MovieData.allMovies
        .where((m) =>
            m.id != movie.id && m.genres.any((g) => movie.genres.contains(g)))
        .take(6)
        .toList();

    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          // App Bar with backdrop
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: Colors.black,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    movie.backdropUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.grey[900],
                      child: const Icon(Icons.movie,
                          color: Colors.white24, size: 80),
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.4, 1.0],
                        colors: [
                          Colors.transparent,
                          Colors.black,
                        ],
                      ),
                    ),
                  ),
                  // Play button overlay
                  GestureDetector(
                    onTap: () => _launchTrailer(context, movie),
                    child: Center(
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white70, width: 2),
                        ),
                        child: const Icon(Icons.play_arrow,
                            color: Colors.white, size: 32),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    movie.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Meta info
                  Row(
                    children: [
                      // Rating badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white38, width: 0.5),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: const Text(
                          '16+',
                          style: TextStyle(color: Colors.white54, fontSize: 11),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        movie.year,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        movie.duration,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: const Text(
                          'HD',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Star rating
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Color(0xFFFFD700), size: 16),
                      const SizedBox(width: 4),
                      Text(
                        '${movie.rating}/10',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Play button
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton.icon(
                      onPressed: () => _launchTrailer(context, movie),
                      icon: movie.trailerUrl != null
                          ? const Icon(Icons.smart_display, color: Colors.black)
                          : const Icon(Icons.play_arrow, color: Colors.black),
                      label: Text(
                        movie.trailerUrl != null ? 'Watch Trailer' : 'Play',
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Download button
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.download_outlined,
                          color: Colors.white),
                      label: const Text(
                        'Download',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[800],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Overview
                  Text(
                    movie.overview,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Genres
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: movie.genres
                        .map((g) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.grey[850],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                g,
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 20),

                  // Action buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _ActionButton(
                        icon: _inMyList ? Icons.check : Icons.add,
                        label: 'My List',
                        onTap: () => setState(() => _inMyList = !_inMyList),
                      ),
                      _ActionButton(
                        icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        label: 'Rate',
                        onTap: () => setState(() => _liked = !_liked),
                      ),
                      _ActionButton(
                        icon: Icons.share_outlined,
                        label: 'Share',
                        onTap: () {},
                      ),
                      _ActionButton(
                        icon: Icons.download_outlined,
                        label: 'Download',
                        onTap: () {},
                      ),
                    ],
                  ),

                  // Tab bar
                  const SizedBox(height: 20),
                  _DetailTabs(
                    selected: _selectedTab,
                    onChanged: (i) => setState(() => _selectedTab = i),
                  ),
                  const SizedBox(height: 16),

                  // Tab content
                  if (_selectedTab == 0) _EpisodesTab(movie: movie),
                  if (_selectedTab == 1) _TrailersTab(movie: movie),
                  if (_selectedTab == 2) _MoreLikeThis(movies: similar),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 4),
          Text(label,
              style: const TextStyle(color: Colors.white60, fontSize: 11)),
        ],
      ),
    );
  }
}

class _DetailTabs extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  const _DetailTabs({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final tabs = ['Episodes', 'Trailers & More', 'More Like This'];
    return Column(
      children: [
        Row(
          children: List.generate(
            tabs.length,
            (i) => Expanded(
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color:
                            selected == i ? Colors.white : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    tabs[i],
                    style: TextStyle(
                      color: selected == i ? Colors.white : Colors.white38,
                      fontSize: 12,
                      fontWeight:
                          selected == i ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const Divider(color: Colors.white12, height: 1),
      ],
    );
  }
}

class _EpisodesTab extends StatelessWidget {
  final Movie movie;
  const _EpisodesTab({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(5, (i) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${i + 1}',
                style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 12),
              Container(
                width: 120,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: Colors.grey[900],
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      movie.backdropUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.movie,
                          color: Colors.white24, size: 30),
                    ),
                    const Center(
                      child: Icon(Icons.play_circle_outline,
                          color: Colors.white70, size: 32),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Episode ${i + 1}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13),
                        ),
                        const Icon(Icons.download_outlined,
                            color: Colors.white54, size: 18),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${45 + (i * 3)}m',
                      style:
                          const TextStyle(color: Colors.white38, fontSize: 11),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      movie.overview
                          .substring(0, (movie.overview.length * 0.4).toInt()),
                      style:
                          const TextStyle(color: Colors.white54, fontSize: 11),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _TrailersTab extends StatelessWidget {
  final Movie movie;
  const _TrailersTab({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: ['Official Trailer', 'Behind the Scenes', 'Featurette']
          .map(
            (label) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.grey[900],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          movie.backdropUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.grey[850],
                          ),
                        ),
                        Container(color: Colors.black45),
                        const Center(
                          child: Icon(Icons.play_circle_fill,
                              color: Colors.white, size: 56),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$label · 2:30',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _MoreLikeThis extends StatelessWidget {
  final List<Movie> movies;
  const _MoreLikeThis({required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return const Center(
        child: Text('No similar titles found',
            style: TextStyle(color: Colors.white54)),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.65,
      ),
      itemCount: movies.length,
      itemBuilder: (_, i) => GestureDetector(
        onTap: () => Navigator.pushReplacementNamed(context, '/detail',
            arguments: movies[i]),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.grey[900],
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.network(
            movies[i].posterUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.movie, color: Colors.white30, size: 30),
          ),
        ),
      ),
    );
  }
}
