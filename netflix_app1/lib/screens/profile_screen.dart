import 'package:flutter/material.dart';
import '../data/movie_data.dart';
import '../models/movie.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Liked movies — pulled from movie data
  final List<Movie> _likedMovies = [
    MovieData.allMovies[0], // Stranger Things
    MovieData.allMovies[3], // Squid Game
    MovieData.allMovies[6], // Dark
    MovieData.allMovies[9], // Narcos
  ];

  // My List movies
  final List<Movie> _myList = [
    MovieData.allMovies[2], // Wednesday
    MovieData.allMovies[1], // The Crown
    MovieData.allMovies[4], // Ozark
    MovieData.allMovies[7], // Bridgerton
  ];

  // Continue watching movies
  final List<_ContinueItem> _continueWatching = [
    _ContinueItem(
        movie: MovieData.allMovies[10], progress: 0.3, episode: 'S1:E3'),
    _ContinueItem(
        movie: MovieData.allMovies[5], progress: 0.65, episode: 'S2:E6'),
    _ContinueItem(
        movie: MovieData.allMovies[8], progress: 0.15, episode: 'S1:E1'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          // AppBar
          SliverAppBar(
            pinned: true,
            backgroundColor: Colors.black,
            elevation: 0,
            title: const Text(
              'My Netflix',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.cast_outlined, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.search, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => _showMenuSheet(context),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Profile Avatar + Name ──────────────────────────
                const SizedBox(height: 24),
                Center(
                  child: Column(
                    children: [
                      // Avatar with yellow background (like the screenshot)
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5A623),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 48,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'cathrine',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.white,
                            size: 22,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ── Notifications card ─────────────────────────────
                _SectionCard(
                  child: Column(
                    children: [
                      _CardHeader(
                        icon: Icons.notifications_outlined,
                        title: 'Notifications',
                        onTap: () {},
                      ),
                      const Divider(color: Colors.white10, height: 1),
                      const _NotificationTile(
                        imageBg: Color(0xFFE50914),
                        icon: Icons.calendar_today_outlined,
                        title: 'Netflix Lookahead',
                        subtitle: 'Explore what\'s coming soon.',
                        date: '6 Apr 2026',
                        hasUnread: true,
                      ),
                      const Divider(color: Colors.white10, height: 1),
                      const _NotificationTile(
                        imageBg: Color(0xFF1B4F8A),
                        imageText: 'THE\nRESIDENCE',
                        title: 'Suggestions for what to watch',
                        subtitle: 'Browse your recommendations.',
                        date: '05 Apr',
                        hasUnread: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ── Downloads card ─────────────────────────────────
                _SectionCard(
                  child: _CardHeader(
                    icon: Icons.download_outlined,
                    title: 'Downloads',
                    subtitle: 'Series and films that you download appear here.',
                    onTap: () {},
                  ),
                ),

                const SizedBox(height: 24),

                // ── Series & Films You've Liked ────────────────────
                _HorizontalSection(
                  title: "Series & Films You've Liked",
                  movies: _likedMovies,
                  showShare: true,
                ),

                const SizedBox(height: 24),

                // ── My List ────────────────────────────────────────
                _HorizontalSection(
                  title: 'My List',
                  movies: _myList,
                  seeAll: true,
                ),

                const SizedBox(height: 24),

                // ── Continue Watching ──────────────────────────────
                _ContinueWatchingSection(items: _continueWatching),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showMenuSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12, bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white30,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const _MenuTile(
              icon: Icons.manage_accounts_outlined, title: 'Manage Profiles'),
          const _MenuTile(icon: Icons.person_outline, title: 'Account'),
          const _MenuTile(icon: Icons.help_outline, title: 'Help'),
          const Divider(color: Colors.white10),
          _MenuTile(
            icon: Icons.logout,
            title: 'Sign Out',
            onTap: () {
              Navigator.pop(context);
              _showSignOutDialog(context);
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text('Sign Out', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to sign out?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white60)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text('Sign Out',
                style: TextStyle(color: Color(0xFFE50914))),
          ),
        ],
      ),
    );
  }
}

// ── Reusable Widgets ─────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }
}

class _CardHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _CardHeader({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style:
                          const TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final Color imageBg;
  final IconData? icon;
  final String? imageText;
  final String title;
  final String subtitle;
  final String date;
  final bool hasUnread;

  const _NotificationTile({
    required this.imageBg,
    this.icon,
    this.imageText,
    required this.title,
    required this.subtitle,
    required this.date,
    this.hasUnread = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Unread dot
          Container(
            width: 8,
            margin: const EdgeInsets.only(top: 20, right: 8),
            child: hasUnread
                ? Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE50914),
                      shape: BoxShape.circle,
                    ),
                  )
                : const SizedBox(width: 8),
          ),

          // Thumbnail
          Container(
            width: 72,
            height: 52,
            decoration: BoxDecoration(
              color: imageBg,
              borderRadius: BorderRadius.circular(6),
            ),
            child: icon != null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'N',
                          style: TextStyle(
                            color: Color(0xFFE50914),
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Icon(icon, color: Colors.white70, size: 18),
                      ],
                    ),
                  )
                : Center(
                    child: Text(
                      imageText ?? '',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: 12),

          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  date,
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HorizontalSection extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final bool showShare;
  final bool seeAll;

  const _HorizontalSection({
    required this.title,
    required this.movies,
    this.showShare = false,
    this.seeAll = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (seeAll)
                GestureDetector(
                  onTap: () {},
                  child: const Row(
                    children: [
                      Text(
                        'See All',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      Icon(Icons.chevron_right,
                          color: Colors.white70, size: 18),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // Horizontal list
        SizedBox(
          height: showShare ? 220 : 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: movies.length,
            itemBuilder: (_, i) => _ProfileMovieCard(
              movie: movies[i],
              showShare: showShare,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileMovieCard extends StatelessWidget {
  final Movie movie;
  final bool showShare;

  const _ProfileMovieCard({
    required this.movie,
    this.showShare = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/detail', arguments: movie),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster
            Container(
              width: 120,
              height: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.grey[900],
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.network(
                movie.posterUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.movie,
                  color: Colors.white24,
                  size: 40,
                ),
              ),
            ),

            // Share button below poster (matching the screenshot layout)
            if (showShare)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: GestureDetector(
                  onTap: () {},
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.send_outlined,
                          color: Colors.white60, size: 14),
                      SizedBox(width: 4),
                      Text(
                        'Share',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ContinueWatchingSection extends StatelessWidget {
  final List<_ContinueItem> items;
  const _ContinueWatchingSection({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Continue Watching',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 165,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            itemBuilder: (_, i) => _ContinueCard(item: items[i]),
          ),
        ),
      ],
    );
  }
}

class _ContinueCard extends StatelessWidget {
  final _ContinueItem item;
  const _ContinueCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.pushNamed(context, '/detail', arguments: item.movie),
      child: Container(
        width: 230,
        height: 140,
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: Colors.grey[900],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              item.movie.backdropUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[850],
              ),
            ),
            // Gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
            // Progress bar
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: LinearProgressIndicator(
                value: item.progress,
                backgroundColor: Colors.white24,
                color: const Color(0xFFE50914),
                minHeight: 3,
              ),
            ),
            // Episode label
            Positioned(
              bottom: 12,
              left: 10,
              child: Text(
                item.episode,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                ),
              ),
            ),
            // Title
            Positioned(
              bottom: 28,
              left: 10,
              right: 10,
              child: Text(
                item.movie.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // Play icon
            const Center(
              child: Icon(
                Icons.play_circle_outline,
                color: Colors.white70,
                size: 40,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const _MenuTile({
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white, size: 22),
      title: Text(title,
          style: const TextStyle(color: Colors.white, fontSize: 14)),
      onTap: onTap ?? () => Navigator.pop(context),
    );
  }
}

// ── Data class ────────────────────────────────────────────────────────────────

class _ContinueItem {
  final Movie movie;
  final double progress;
  final String episode;

  const _ContinueItem({
    required this.movie,
    required this.progress,
    required this.episode,
  });
}
