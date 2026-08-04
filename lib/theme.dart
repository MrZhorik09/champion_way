import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Фирменные цвета «Путь чемпиона» — глубокий синий + золото.
class AppColors {
  static const Color navy = Color(0xFF0A1B44);
  static const Color navyDeep = Color(0xFF050E28);
  static const Color navyLight = Color(0xFF14306E);
  static const Color gold = Color(0xFFEBBE4C);
  static const Color goldBright = Color(0xFFFCDB7E);

  // Акцентные цвета категорий.
  static const Color athlete = Color(0xFFFF5A5A);
  static const Color coach = Color(0xFF22C77E);
  static const Color parent = Color(0xFF3B9EFF);
  static const Color rival = Color(0xFFF5C518);
  static const Color partner = Color(0xFFFF9F43);
  static const Color team = Color(0xFFE857C4);
}

class AppTheme {
  static ThemeData get theme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.navy,
        primary: AppColors.gold,
        secondary: AppColors.gold,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: AppColors.navyDeep,
    );
    return base.copyWith(
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
    );
  }

  static const LinearGradient navyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.navyLight, AppColors.navy, AppColors.navyDeep],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.goldBright, AppColors.gold],
  );

  static TextStyle heading(double size, {Color color = Colors.white}) =>
      GoogleFonts.poppins(
        fontSize: size,
        fontWeight: FontWeight.w800,
        color: color,
        height: 1.1,
      );
}

/// Общий премиум-фон: тёмно-синий градиент + мягкие цветные свечения.
class AppBackground extends StatelessWidget {
  final Widget child;
  final List<Color> glows;
  const AppBackground({
    super.key,
    required this.child,
    this.glows = const [AppColors.gold, AppColors.parent],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.navyGradient),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            right: -100,
            child: _Blob(color: glows.first, size: 340),
          ),
          Positioned(
            bottom: -140,
            left: -120,
            child: _Blob(
              color: glows.length > 1 ? glows[1] : glows.first,
              size: 320,
            ),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  final Color color;
  final double size;
  const _Blob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.22),
          ),
        ),
      ),
    );
  }
}

/// Матовое «стеклянное» покрытие для карточек и панелей.
class Glass extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsets padding;
  final double opacity;
  const Glass({
    super.key,
    required this.child,
    this.radius = 22,
    this.padding = const EdgeInsets.all(16),
    this.opacity = 0.08,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(opacity),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: Colors.white.withOpacity(0.14)),
          ),
          child: child,
        ),
      ),
    );
  }
}
