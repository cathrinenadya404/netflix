import 'package:flutter/material.dart';
import '../utils/netflix_colors.dart';
import '../widgets/netflix_logo.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Poster data for the grid
  final List<_PosterItem> _page1Posters = [
    _PosterItem('BTS', 'The Comeback Live', Colors.grey[900]!),
    _PosterItem('Keluarga Yang\nTak Dirindukan', '', const Color(0xFF4A2C6A)),
    _PosterItem('The Verdict', '', Colors.grey[800]!),
    _PosterItem('Sore', 'A Wife From The Future', const Color(0xFF1A3A4A)),
    _PosterItem('One Piece', '', const Color(0xFF6B2D8B)),
    _PosterItem('Kang Solah', '', const Color(0xFF1A2A1A)),
    _PosterItem('Jumbo', '', const Color(0xFF6B2D1A)),
    _PosterItem('Boyfriend\nOn Demand', '', const Color(0xFF2A1A3A)),
    _PosterItem('Last\nOf You', '', const Color(0xFF1A3A2A)),
  ];

  final List<_PosterItem> _page2Posters = [
    _PosterItem('Undercover', '', Colors.grey[850]!),
    _PosterItem('Unicorn Academy', '', const Color(0xFF3A1A6A)),
    _PosterItem('', '', Colors.grey[900]!),
    _PosterItem('Reporter', '', const Color(0xFF4A3A1A)),
    _PosterItem('K-Pop\nDemon Hunters', '', const Color(0xFF2A1A5A)),
    _PosterItem('The Dinosaurs', '', const Color(0xFF0A2A3A)),
    _PosterItem('The Art\nOf Sarah', '', Colors.grey[800]!),
    _PosterItem('Boyfriend\nOn Demand', '', const Color(0xFF3A1A2A)),
    _PosterItem('BTS', 'The Comeback Live', Colors.grey[900]!),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NetflixColors.black,
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            children: [
              _OnboardingPage(
                posters: _page1Posters,
                title: 'Movies, shows, and\ngames in just a few\ntaps',
              ),
              _OnboardingPage(
                posters: _page2Posters,
                title: 'Ready for endless\nentertainment?',
                features: const [
                  'Watch movies and shows offline',
                  'New releases added weekly',
                  'Cancel anytime',
                ],
              ),
            ],
          ),
          // Top bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const NetflixLogo(),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.more_vert, color: Colors.white),
                        onPressed: () {},
                      ),
                      _SignInButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const LoginScreen()),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Bottom section
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _BottomSection(
              currentPage: _currentPage,
              onGetStarted: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final List<_PosterItem> posters;
  final String title;
  final List<String>? features;

  const _OnboardingPage({
    required this.posters,
    required this.title,
    this.features,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        // Poster grid
        SizedBox(
          height: size.height * 0.62,
          child: _PosterGrid(posters: posters),
        ),
        // Gradient overlay
        Positioned(
          top: size.height * 0.35,
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  NetflixColors.black.withOpacity(0.85),
                  NetflixColors.black,
                  NetflixColors.black,
                ],
                stops: const [0, 0.3, 0.55, 1],
              ),
            ),
          ),
        ),
        // Title + features
        Positioned(
          left: 20,
          right: 20,
          bottom: 210,
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
              if (features != null) ...[
                const SizedBox(height: 28),
                ...features!.map(
                  (f) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        const Icon(Icons.check,
                            color: NetflixColors.red, size: 22),
                        const SizedBox(width: 12),
                        Text(
                          f,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _PosterGrid extends StatelessWidget {
  final List<_PosterItem> posters;
  const _PosterGrid({required this.posters});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.05,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(4),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
          childAspectRatio: 0.67,
        ),
        itemCount: posters.length,
        itemBuilder: (context, index) {
          final p = posters[index];
          return Container(
            decoration: BoxDecoration(
              color: p.color,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Stack(
              children: [
                // Simulated gradient overlay
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        p.color.withOpacity(0.3),
                        p.color,
                      ],
                    ),
                  ),
                ),
                // Netflix N badge (for some posters)
                if (index % 3 == 1)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      width: 16,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: NetflixColors.red,
                      ),
                      child: const Center(
                        child: Text(
                          'N',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                // Title
                Positioned(
                  bottom: 8,
                  left: 6,
                  right: 6,
                  child: Text(
                    p.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      shadows: [
                        Shadow(
                            color: Colors.black,
                            blurRadius: 4,
                            offset: Offset(0, 1))
                      ],
                    ),
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BottomSection extends StatelessWidget {
  final int currentPage;
  final VoidCallback onGetStarted;

  const _BottomSection({
    required this.currentPage,
    required this.onGetStarted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Page indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(2, (i) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: i == currentPage ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == currentPage
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          // CTA box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(color: NetflixColors.red.withOpacity(0.6)),
              borderRadius: BorderRadius.circular(8),
              color: Colors.black.withOpacity(0.4),
            ),
            child: Column(
              children: [
                const Text(
                  'Create a Netflix account and more.',
                  style: TextStyle(color: Colors.white, fontSize: 15),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: onGetStarted,
                  child: const Text(
                    'Go to netflix.com/more',
                    style: TextStyle(
                      color: Color(0xFF4A9EFF),
                      fontSize: 15,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SignInButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _SignInButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: const Text(
          'Sign In',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _PosterItem {
  final String title;
  final String subtitle;
  final Color color;
  _PosterItem(this.title, this.subtitle, this.color);
}
