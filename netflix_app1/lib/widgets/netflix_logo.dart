import 'package:flutter/material.dart';
import '../utils/netflix_colors.dart';

// Netflix Logo Widget
class NetflixLogo extends StatelessWidget {
  const NetflixLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'NETFLIX',
      style: TextStyle(
        color: NetflixColors.red,
        fontSize: 26,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.5,
        fontFamily: 'serif',
      ),
    );
  }
}
