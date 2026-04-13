import 'package:flutter/material.dart';

class NetflixColors {
  static const Color red = Color(0xFFE50914);
  static const Color black = Color(0xFF000000);
  static const Color darkBg = Color(0xFF1A0000);
  static const Color cardBg = Color(0xFF2A0A0A);
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey = Color(0xFF808080);
  static const Color lightGrey = Color(0xFFB0B0B0);
  static const Color inputBg = Color(0xFF2B2B2B);
  static const Color profileBg = Color(0xFF1A1A1A);
}

class NetflixTextStyles {
  static const TextStyle headline = TextStyle(
    color: NetflixColors.white,
    fontSize: 28,
    fontWeight: FontWeight.w800,
    height: 1.2,
  );

  static const TextStyle body = TextStyle(
    color: NetflixColors.lightGrey,
    fontSize: 16,
    height: 1.5,
  );

  static const TextStyle buttonText = TextStyle(
    color: NetflixColors.white,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
  );

  static const TextStyle linkText = TextStyle(
    color: NetflixColors.white,
    fontSize: 14,
    decoration: TextDecoration.underline,
    decorationColor: NetflixColors.white,
  );

  static const TextStyle hintText = TextStyle(
    color: NetflixColors.grey,
    fontSize: 16,
  );
}
