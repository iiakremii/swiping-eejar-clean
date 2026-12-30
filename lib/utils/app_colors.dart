import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFFFF4458); // Main brand red
  static const Color secondary = Color(0xFF42CCA0); // Like green
  static const Color accent = Color(0xFFFFD700); // Gold accent

  // Backgrounds
  static const Color background = Color(0xFFF8F8F8);
  static const Color cardBackground = Colors.white;
  static const Color scaffoldBackground = Color(0xFFF8F8F8);
  static const Color inputBackground = Color(0xFFF2F2F2);

  // Shadows & Borders
  static const Color shadow = Color(0x1A000000);
  static const Color border = Color(0xFFE0E0E0);
  static const Color shadowColor = Color(0x1A000000);

  // Text
  static const Color textPrimary = Color(0xFF2C2C2C);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textLight = Colors.white;
  static const Color textDisabled = Color(0xFFBDBDBD);

  // Actions
  static const Color like = Color(0xFF42CCA0);
  static const Color dislike = Color(0xFFFF4458);
  static const Color rewind = Color(0xFF757575);
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFFBC02D);

  // Gradients
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      Colors.black38,
    ],
  );

  static const LinearGradient likeGradient = LinearGradient(
    colors: [Color(0xFF42CCA0), Color(0xFF36B393)],
  );

  static const LinearGradient bottomCardGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Colors.black54,
      Colors.transparent,
    ],
  );

  static const Color likeColor = like;
  static const Color dislikeColor = dislike;
  static const Color rewindColor = rewind;
  static const Color gray900 = Color(0xFF212121); // Dark gray
}
