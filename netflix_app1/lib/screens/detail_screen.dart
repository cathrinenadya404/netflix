import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  int _selectedTab = 0;

  // ── Trailer launcher ─────────────────────────────────────────────────────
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

  // ── Download bottom sheet ────────────────────────────────────────────────
  void _showDownloadSheet(BuildContext context, Movie movie) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _DownloadSheet(movie: movie),
    );
  }

  // ── Share bottom sheet ───────────────────────────────────────────────────
  void _showShareSheet(BuildContext context, Movie movie) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ShareSheet(movie: movie),
    );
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
          // ── App Bar with backdrop ────────────────────────────────────────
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
                        colors: [Colors.transparent, Colors.black],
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
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white38, width: 0.5),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: const Text('16+',
                            style:
                                TextStyle(color: Colors.white54, fontSize: 11)),
                      ),
                      const SizedBox(width: 8),
                      Text(movie.year,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 13)),
                      const SizedBox(width: 8),
                      Text(movie.duration,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 13)),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: const Text('HD',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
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
                      Text('${movie.rating}/10',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Watch Trailer button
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

                  // Download button → opens download sheet
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton.icon(
                      onPressed: () => _showDownloadSheet(context, movie),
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
                        color: Colors.white, fontSize: 14, height: 1.5),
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
                              child: Text(g,
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 12)),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 20),

                  // ── Action buttons ───────────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _ActionButton(
                        icon: _inMyList ? Icons.check : Icons.add,
                        label: 'My List',
                        onTap: () {
                          setState(() => _inMyList = !_inMyList);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(_inMyList
                                  ? 'Added to My List'
                                  : 'Removed from My List'),
                              backgroundColor: const Color(0xFF1A1A1A),
                            ),
                          );
                        },
                      ),
                      _ActionButton(
                        icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        label: 'Rate',
                        onTap: () {
                          setState(() => _liked = !_liked);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(_liked
                                  ? 'Added to Liked'
                                  : 'Removed from Liked'),
                              backgroundColor: const Color(0xFF1A1A1A),
                            ),
                          );
                        },
                      ),
                      _ActionButton(
                        icon: Icons.share_outlined,
                        label: 'Share',
                        onTap: () => _showShareSheet(context, movie),
                      ),
                      _ActionButton(
                        icon: Icons.download_outlined,
                        label: 'Download',
                        onTap: () => _showDownloadSheet(context, movie),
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

// ═════════════════════════════════════════════════════════════════════════════
// DOWNLOAD BOTTOM SHEET
// ═════════════════════════════════════════════════════════════════════════════

class _DownloadSheet extends StatefulWidget {
  final Movie movie;
  const _DownloadSheet({required this.movie});

  @override
  State<_DownloadSheet> createState() => _DownloadSheetState();
}

class _DownloadSheetState extends State<_DownloadSheet> {
  int _selectedQuality = 1; // 0=Low, 1=Standard, 2=High
  bool _downloading = false;
  double _progress = 0.0;

  final List<_QualityOption> _qualities = const [
    _QualityOption(label: 'Low', size: '120 MB', resolution: '480p'),
    _QualityOption(label: 'Standard', size: '350 MB', resolution: '720p'),
    _QualityOption(label: 'High', size: '900 MB', resolution: '1080p'),
  ];

  Future<void> _startDownload() async {
    setState(() => _downloading = true);
    // Simulate download progress
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 180));
      if (mounted) setState(() => _progress = i / 10);
    }
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle,
                  color: Color(0xFF46D369), size: 18),
              const SizedBox(width: 10),
              Text(
                '${widget.movie.title} downloaded successfully',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF1A1A1A),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12, bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Movie info row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.network(
                    widget.movie.posterUrl,
                    width: 56,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 56,
                      height: 80,
                      color: Colors.grey[800],
                      child: const Icon(Icons.movie,
                          color: Colors.white30, size: 24),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.movie.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${widget.movie.year} · ${widget.movie.duration}',
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Download Quality',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Quality selector
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: List.generate(_qualities.length, (i) {
                final q = _qualities[i];
                final selected = _selectedQuality == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: _downloading
                        ? null
                        : () => setState(() => _selectedQuality = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: EdgeInsets.only(right: i < 2 ? 10 : 0),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFFE50914).withValues(alpha: 0.15)
                            : Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFFE50914)
                              : Colors.white.withValues(alpha: 0.1),
                          width: selected ? 1.5 : 0.8,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            q.resolution,
                            style: TextStyle(
                              color: selected ? Colors.white : Colors.white54,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            q.label,
                            style: TextStyle(
                              color: selected ? Colors.white70 : Colors.white30,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            q.size,
                            style: TextStyle(
                              color: selected
                                  ? const Color(0xFFE50914)
                                  : Colors.white24,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 20),

          // Storage info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(Icons.phone_android,
                    color: Colors.white38, size: 16),
                const SizedBox(width: 8),
                const Text('Device storage',
                    style: TextStyle(color: Colors.white38, fontSize: 12)),
                const Spacer(),
                Text(
                  '28.4 GB free',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(height: 6),

          // Storage bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: 0.55,
                backgroundColor: Colors.white12,
                color: const Color(0xFFE50914),
                minHeight: 4,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Progress bar (when downloading)
          if (_downloading) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Downloading...',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 12)),
                      Text(
                        '${(_progress * 100).toInt()}%',
                        style: const TextStyle(
                            color: Color(0xFFE50914), fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: _progress,
                      backgroundColor: Colors.white12,
                      color: const Color(0xFFE50914),
                      minHeight: 5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Download button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _downloading ? null : _startDownload,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE50914),
                  disabledBackgroundColor:
                      const Color(0xFFE50914).withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: _downloading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.download_outlined,
                              color: Colors.white, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Download ${_qualities[_selectedQuality].resolution}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Cancel
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel',
                style: TextStyle(color: Colors.white54, fontSize: 14)),
          ),
        ],
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// SHARE BOTTOM SHEET
// ═════════════════════════════════════════════════════════════════════════════

class _ShareSheet extends StatelessWidget {
  final Movie movie;
  const _ShareSheet({required this.movie});

  Future<void> _launchApp(
      BuildContext context, String url, String appName) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$appName is not installed.'),
            backgroundColor: const Color(0xFF1A1A1A),
          ),
        );
      }
    }
  }

  String get _shareText =>
      'Watch "${movie.title}" on Netflix! ${movie.trailerUrl ?? "https://netflix.com"}';

  @override
  Widget build(BuildContext context) {
    final shareApps = [
      _ShareApp(
        name: 'WhatsApp',
        icon: _SvgIcon.whatsapp,
        color: Colors.white, // ← was Color(0xFF25D366)
        onTap: () {
          Navigator.pop(context);
          _launchApp(
            context,
            'whatsapp://send?text=${Uri.encodeComponent(_shareText)}',
            'WhatsApp',
          );
        },
      ),
      _ShareApp(
        name: 'Instagram',
        icon: _SvgIcon.instagram,
        color: Colors.white, // ← was Color(0xFFE1306C)
        onTap: () {
          Navigator.pop(context);
          _launchApp(context, 'instagram://app', 'Instagram');
        },
      ),
      _ShareApp(
        name: 'Telegram',
        icon: _SvgIcon.telegram,
        color: Colors.white, // ← was Color(0xFF2AABEE)
        onTap: () {
          Navigator.pop(context);
          _launchApp(
            context,
            'tg://msg?text=${Uri.encodeComponent(_shareText)}',
            'Telegram',
          );
        },
      ),
      _ShareApp(
        name: 'Twitter/X',
        icon: _SvgIcon.twitter,
        color: Colors.white, // ← was Color(0xFF000000)
        onTap: () {
          Navigator.pop(context);
          _launchApp(
            context,
            'https://twitter.com/intent/tweet?text=${Uri.encodeComponent(_shareText)}',
            'Twitter',
          );
        },
      ),
      _ShareApp(
        name: 'Facebook',
        icon: _SvgIcon.facebook,
        color: Colors.white, // ← was Color(0xFF1877F2)
        onTap: () {
          Navigator.pop(context);
          _launchApp(
            context,
            'https://www.facebook.com/sharer/sharer.php?u=${Uri.encodeComponent(movie.trailerUrl ?? "https://netflix.com")}',
            'Facebook',
          );
        },
      ),
      _ShareApp(
        name: 'Line',
        icon: _SvgIcon.line,
        color: Colors.white, // ← was Color(0xFF06C755)
        onTap: () {
          Navigator.pop(context);
          _launchApp(
            context,
            'line://msg/text/${Uri.encodeComponent(_shareText)}',
            'Line',
          );
        },
      ),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12, bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Title
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Share to',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // App grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children:
                  shareApps.map((app) => _ShareAppIcon(app: app)).toList(),
            ),
          ),

          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: Colors.white12),
          ),
          const SizedBox(height: 12),

          // Copy link row
          _ShareActionTile(
            icon: Icons.link,
            iconBg: const Color(0xFF2A2A2A),
            title: 'Copy link',
            subtitle: movie.trailerUrl ?? 'https://netflix.com',
            onTap: () async {
              await Clipboard.setData(
                ClipboardData(text: movie.trailerUrl ?? 'https://netflix.com'),
              );
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.check_circle,
                            color: Color(0xFF46D369), size: 18),
                        SizedBox(width: 10),
                        Text('Link copied to clipboard',
                            style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    backgroundColor: Color(0xFF1A1A1A),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
          ),

          const SizedBox(height: 4),

          // Send via SMS
          _ShareActionTile(
            icon: Icons.sms_outlined,
            iconBg: const Color(0xFF1C8ADB),
            title: 'Send as message',
            subtitle: 'SMS or messaging app',
            onTap: () async {
              final uri =
                  Uri.parse('sms:?body=${Uri.encodeComponent(_shareText)}');
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              }
              if (context.mounted) Navigator.pop(context);
            },
          ),

          const SizedBox(height: 4),

          // Send via Email
          _ShareActionTile(
            icon: Icons.email_outlined,
            iconBg: const Color(0xFFEA4335),
            title: 'Send via email',
            subtitle: 'Open mail app',
            onTap: () async {
              final uri = Uri.parse(
                'mailto:?subject=${Uri.encodeComponent("Watch ${movie.title} on Netflix")}&body=${Uri.encodeComponent(_shareText)}',
              );
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              }
              if (context.mounted) Navigator.pop(context);
            },
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ── Share app icon widget ─────────────────────────────────────────────────

class _ShareAppIcon extends StatelessWidget {
  final _ShareApp app;
  const _ShareAppIcon({required this.app});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: app.onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: app.color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: app.icon,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            app.name,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

// ── Share action tile (copy, SMS, email) ──────────────────────────────────

class _ShareActionTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ShareActionTile({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: iconBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
      title: Text(title,
          style: const TextStyle(
              color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle,
          style: const TextStyle(color: Colors.white38, fontSize: 11)),
      trailing:
          const Icon(Icons.chevron_right, color: Colors.white24, size: 18),
    );
  }
}

class _SvgIcon {
  static Widget get whatsapp => Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/WhatsApp.svg/512px-WhatsApp.svg.png',
        width: 30,
        height: 30,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.chat, color: Colors.green, size: 26),
      );

  static Widget get instagram => Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a5/Instagram_icon.png/600px-Instagram_icon.png',
        width: 30,
        height: 30,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.camera_alt, color: Colors.pink, size: 26),
      );

  static Widget get telegram => Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/Telegram_logo.svg/512px-Telegram_logo.svg.png',
        width: 30,
        height: 30,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.send, color: Colors.blue, size: 26),
      );

  static Widget get twitter => Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/5/53/X_logo_2023_original.svg/512px-X_logo_2023_original.svg.png',
        width: 26,
        height: 26,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.alternate_email, color: Colors.black, size: 26),
      );

  static Widget get facebook => Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b9/2023_Facebook_icon.svg/512px-2023_Facebook_icon.svg.png',
        width: 30,
        height: 30,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.facebook, color: Colors.blue, size: 26),
      );

  static Widget get line => Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/LINE_logo.svg/512px-LINE_logo.svg.png',
        width: 30,
        height: 30,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.message, color: Colors.green, size: 26),
      );
}

class _WhatsAppPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width * 0.42;

    // Speech bubble circle
    canvas.drawCircle(Offset(cx, cy), r, paint);

    // Tail
    final tailPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final path = Path()
      ..moveTo(cx - r * 0.3, cy + r * 0.7)
      ..lineTo(cx - r * 0.7, cy + r * 1.05)
      ..lineTo(cx - r * 0.05, cy + r * 0.85)
      ..close();
    canvas.drawPath(path, tailPaint);

    // Phone handset icon inside
    final phonePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    final phonePath = Path()
      ..moveTo(cx - 4, cy - 5)
      ..cubicTo(cx - 5, cy - 7, cx - 7, cy - 7, cx - 7, cy - 5)
      ..cubicTo(cx - 7, cy - 2, cx - 3, cy + 3, cx, cy + 5)
      ..cubicTo(cx + 3, cy + 7, cx + 7, cy + 7, cx + 7, cy + 5)
      ..cubicTo(cx + 7, cy + 3, cx + 5, cy + 1, cx + 3, cy + 2);
    canvas.drawPath(phonePath, phonePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _InstagramPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final boxR = size.width * 0.38;
    final cornerR = size.width * 0.1;

    // Rounded square
    final rrect = RRect.fromRectAndRadius(
      Rect.fromCenter(
          center: Offset(cx, cy), width: boxR * 2, height: boxR * 2),
      Radius.circular(cornerR),
    );
    canvas.drawRRect(rrect, paint);

    // Circle (lens)
    canvas.drawCircle(Offset(cx, cy), boxR * 0.5, paint);

    // Dot (top right)
    final dotPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
        Offset(cx + boxR * 0.6, cy - boxR * 0.6), size.width * 0.06, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TelegramPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Paper plane shape
    final path = Path()
      ..moveTo(cx - 11, cy + 1)
      ..lineTo(cx + 12, cy - 6)
      ..lineTo(cx - 3, cy + 10)
      ..lineTo(cx - 3, cy + 3)
      ..lineTo(cx + 5, cy - 1)
      ..lineTo(cx - 8, cy + 1)
      ..close();
    canvas.drawPath(path, paint);

    // Bottom fold
    final fold = Path()
      ..moveTo(cx - 3, cy + 3)
      ..lineTo(cx + 1, cy + 10)
      ..lineTo(cx + 5, cy + 5)
      ..close();
    canvas.drawPath(fold, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TwitterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // X shape
    final path = Path()
      ..moveTo(size.width * 0.12, size.height * 0.1)
      ..lineTo(size.width * 0.3, size.height * 0.1)
      ..lineTo(size.width * 0.88, size.height * 0.88)
      ..lineTo(size.width * 0.7, size.height * 0.88)
      ..close();
    canvas.drawPath(path, paint);

    final path2 = Path()
      ..moveTo(size.width * 0.7, size.height * 0.1)
      ..lineTo(size.width * 0.88, size.height * 0.1)
      ..lineTo(size.width * 0.3, size.height * 0.88)
      ..lineTo(size.width * 0.12, size.height * 0.88)
      ..close();
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FacebookPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;

    // "f" letter
    final path = Path()
      ..moveTo(cx + 2, size.height * 0.42)
      ..lineTo(cx + 7, size.height * 0.42)
      ..lineTo(cx + 7, size.height * 0.35)
      ..lineTo(cx + 2, size.height * 0.35)
      ..lineTo(cx + 2, size.height * 0.28)
      ..cubicTo(cx + 2, size.height * 0.18, cx + 4, size.height * 0.14, cx + 8,
          size.height * 0.14)
      ..lineTo(cx + 8, size.height * 0.22)
      ..cubicTo(cx + 6, size.height * 0.22, cx + 5, size.height * 0.24, cx + 5,
          size.height * 0.28)
      ..lineTo(cx + 5, size.height * 0.35)
      ..lineTo(cx + 8, size.height * 0.35)
      ..lineTo(cx + 7.2, size.height * 0.42)
      ..lineTo(cx + 5, size.height * 0.42)
      ..lineTo(cx + 5, size.height * 0.86)
      ..lineTo(cx + 2, size.height * 0.86)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Speech bubble
    final bubblePath = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromCenter(
            center: Offset(cx, cy - 1),
            width: size.width * 0.78,
            height: size.height * 0.6),
        Radius.circular(size.width * 0.14),
      ));
    canvas.drawPath(bubblePath, paint);

    // Lines inside bubble (like text)
    final linePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(cx - 6, cy - 4), Offset(cx + 6, cy - 4), linePaint);
    canvas.drawLine(Offset(cx - 6, cy + 1), Offset(cx + 3, cy + 1), linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ═════════════════════════════════════════════════════════════════════════════
// DATA CLASSES
// ═════════════════════════════════════════════════════════════════════════════

class _QualityOption {
  final String label;
  final String size;
  final String resolution;
  const _QualityOption(
      {required this.label, required this.size, required this.resolution});
}

class _ShareApp {
  final String name;
  final Widget icon;
  final Color color;
  final VoidCallback onTap;
  const _ShareApp(
      {required this.name,
      required this.icon,
      required this.color,
      required this.onTap});
}

// ═════════════════════════════════════════════════════════════════════════════
// EXISTING WIDGETS (unchanged)
// ═════════════════════════════════════════════════════════════════════════════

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
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text('Downloading Episode ${i + 1}...'),
                                backgroundColor: const Color(0xFF1A1A1A),
                              ),
                            );
                          },
                          child: const Icon(Icons.download_outlined,
                              color: Colors.white54, size: 18),
                        ),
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
                          errorBuilder: (_, __, ___) =>
                              Container(color: Colors.grey[850]),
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
