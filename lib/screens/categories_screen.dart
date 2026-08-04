import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data.dart';
import '../l10n.dart';
import '../theme.dart';
import 'videos_screen.dart';

/// Главный экран: ледяная тема плаката, брендовая плашка «Психология спорта»
/// и ровная сетка из 6 категорий.
class CategoriesScreen extends StatefulWidget {
  final Lang lang;
  const CategoriesScreen({super.key, required this.lang});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _intro;

  static const _shortRu = {
    'athlete': 'Я',
    'coach': 'Тренер',
    'parent': 'Родители',
    'rival': 'Соперник',
    'partner': 'Напарник',
    'team': 'Команда',
  };
  static const _shortKz = {
    'athlete': 'Спортшы',
    'coach': 'Жаттықтырушы',
    'parent': 'Ата-ана',
    'rival': 'Қарсылас',
    'partner': 'Серіктес',
    'team': 'Команда',
  };
  // Порядок карточек в сетке.
  static const _order = [
    'athlete',
    'parent',
    'coach',
    'partner',
    'team',
    'rival'
  ];

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..forward();
  }

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  Category _cat(String key) => kCategories.firstWhere((c) => c.key == key);
  String _short(String key) =>
      (widget.lang == Lang.ru ? _shortRu : _shortKz)[key] ?? key;

  Widget _card(int i) {
    final key = _order[i];
    final cat = _cat(key);
    final start = (i * 0.08).clamp(0.0, 0.6);
    final anim = CurvedAnimation(
      parent: _intro,
      curve: Interval(start, 1.0, curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: anim,
      builder: (_, child) => Opacity(
        opacity: anim.value,
        child: Transform.translate(
            offset: Offset(0, 26 * (1 - anim.value)), child: child),
      ),
      child: _CategoryTile(
        category: cat,
        label: _short(key),
        lang: widget.lang,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => VideosScreen(category: cat, lang: widget.lang),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S(widget.lang);

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: _IcyBackground()),
          SafeArea(
            child: Column(
              children: [
                // Шапка.
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 12, 4),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(11),
                        child: Image.asset('assets/images/logo.png',
                            width: 40, height: 40, fit: BoxFit.cover),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(s.appTitle,
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF0A2A5E),
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            )),
                      ),
                      Tooltip(
                        message: s.changeLanguage,
                        child: Material(
                          color: Colors.white.withOpacity(0.65),
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => Navigator.of(context).pop(),
                            child: const Padding(
                              padding: EdgeInsets.all(9),
                              child: Icon(Icons.translate_rounded,
                                  color: Color(0xFF0A2A5E), size: 20),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Брендовая плашка «Психология спорта».
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.navyLight, AppColors.navy],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                          color: AppColors.gold.withOpacity(0.9), width: 1.4),
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.navy.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4)),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.emoji_events_rounded,
                            color: AppColors.goldBright, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          (s.isRu ? 'ПСИХОЛОГИЯ СПОРТА' : 'СПОРТ ПСИХОЛОГИЯСЫ'),
                          style: GoogleFonts.poppins(
                            color: AppColors.goldBright,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Сетка категорий 3×2 без прокрутки.
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 2, 14, 14),
                    child: Column(
                      children: [
                        for (int row = 0; row < 3; row++) ...[
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(child: _card(row * 2)),
                                const SizedBox(width: 12),
                                Expanded(child: _card(row * 2 + 1)),
                              ],
                            ),
                          ),
                          if (row < 2) const SizedBox(height: 12),
                        ],
                      ],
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

/// Ледяной синий фон со снежинками.
class _IcyBackground extends StatelessWidget {
  const _IcyBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFD6ECFF), Color(0xFF9AC6EE), Color(0xFF6FA6DA)],
        ),
      ),
      child: CustomPaint(painter: _SnowPainter(), size: Size.infinite),
    );
  }
}

class _SnowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(7);
    final paint = Paint();
    for (int i = 0; i < 55; i++) {
      final x = rnd.nextDouble() * size.width;
      final y = rnd.nextDouble() * size.height;
      final r = rnd.nextDouble() * 2.2 + 0.6;
      paint.color = Colors.white.withOpacity(0.2 + rnd.nextDouble() * 0.4);
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Карточка категории.
class _CategoryTile extends StatelessWidget {
  final Category category;
  final String label;
  final Lang lang;
  final VoidCallback onTap;
  const _CategoryTile({
    required this.category,
    required this.label,
    required this.lang,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Color.lerp(category.color, Colors.black, 0.28)!;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [category.color, dark],
            ),
            border: Border.all(color: Colors.white.withOpacity(0.9), width: 2),
            boxShadow: [
              BoxShadow(
                color: category.color.withOpacity(0.45),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Глянцевый блик.
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 54,
                  decoration: BoxDecoration(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(22)),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withOpacity(0.28),
                        Colors.white.withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
                child: Column(
                  children: [
                    // Крупный круглый стикер — заполняет карточку.
                    Expanded(
                      child: Center(
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.9),
                                  width: 3),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.20),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Center(
                              child: FractionallySizedBox(
                                widthFactor: 0.62,
                                heightFactor: 0.62,
                                child: Hero(
                                  tag: 'cat_${category.key}',
                                  child: Image.asset(category.asset,
                                      fit: BoxFit.contain),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
