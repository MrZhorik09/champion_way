import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n.dart';
import '../theme.dart';
import 'categories_screen.dart';

/// Стартовый экран — «живая» заставка с логотипом и выбором языка.
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen>
    with TickerProviderStateMixin {
  late final AnimationController _loop;
  late final AnimationController _intro;

  @override
  void initState() {
    super.initState();
    _loop = AnimationController(vsync: this, duration: const Duration(seconds: 4))
      ..repeat(reverse: true);
    _intro = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..forward();
  }

  @override
  void dispose() {
    _loop.dispose();
    _intro.dispose();
    super.dispose();
  }

  void _open(Lang lang) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, a, __) => CategoriesScreen(lang: lang),
        transitionsBuilder: (_, a, __, child) =>
            FadeTransition(opacity: a, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        glows: const [AppColors.gold, AppColors.team],
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              children: [
                const Spacer(flex: 3),
                _AnimatedLogo(loop: _loop, intro: _intro),
                const SizedBox(height: 30),
                _fadeUp(
                  0.35,
                  Text('ПУТЬ ЧЕМПИОНА',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: AppColors.goldBright,
                        fontSize: 27,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                      )),
                ),
                const SizedBox(height: 10),
                _fadeUp(0.45, const _GoldDivider()),
                const SizedBox(height: 10),
                _fadeUp(
                  0.5,
                  Text('ЖЕҢІМПАЗ ЖОЛЫ',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 4,
                      )),
                ),
                const Spacer(flex: 3),
                _fadeUp(
                  0.62,
                  _LangButton(
                    label: const S(Lang.kz).kazakhBtn,
                    hint: 'Қазақ тілінде көру',
                    filled: true,
                    onTap: () => _open(Lang.kz),
                  ),
                ),
                const SizedBox(height: 14),
                _fadeUp(
                  0.74,
                  _LangButton(
                    label: const S(Lang.ru).russianBtn,
                    hint: 'Смотреть на русском',
                    filled: false,
                    onTap: () => _open(Lang.ru),
                  ),
                ),
                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fadeUp(double start, Widget child) {
    final anim = CurvedAnimation(
      parent: _intro,
      curve: Interval(start, 1.0, curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: anim,
      builder: (_, __) => Opacity(
        opacity: anim.value,
        child: Transform.translate(
            offset: Offset(0, 26 * (1 - anim.value)), child: child),
      ),
    );
  }
}

/// Золотой разделитель с ромбом по центру.
class _GoldDivider extends StatelessWidget {
  const _GoldDivider();
  @override
  Widget build(BuildContext context) {
    Widget line() => Container(
          width: 46,
          height: 1.6,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              AppColors.gold.withOpacity(0),
              AppColors.gold,
            ]),
          ),
        );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        line(),
        const SizedBox(width: 8),
        Transform.rotate(
          angle: math.pi / 4,
          child: Container(width: 7, height: 7, color: AppColors.gold),
        ),
        const SizedBox(width: 8),
        Transform(
          alignment: Alignment.center,
          transform: Matrix4.rotationY(math.pi),
          child: line(),
        ),
      ],
    );
  }
}

class _AnimatedLogo extends StatelessWidget {
  final AnimationController loop;
  final AnimationController intro;
  const _AnimatedLogo({required this.loop, required this.intro});

  @override
  Widget build(BuildContext context) {
    final introCurve = CurvedAnimation(
        parent: intro, curve: const Interval(0, 0.7, curve: Curves.easeOutBack));
    return AnimatedBuilder(
      animation: Listenable.merge([loop, intro]),
      builder: (_, __) {
        final breathe = math.sin(loop.value * math.pi * 2);
        final scale = (0.6 + 0.4 * introCurve.value) * (1 + breathe * 0.015);
        final glow = 0.4 + 0.3 * ((breathe + 1) / 2);
        return Opacity(
          opacity: intro.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, breathe * 6),
            child: Transform.scale(
              scale: scale,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.gold.withOpacity(glow),
                        blurRadius: 55,
                        spreadRadius: 4),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: Image.asset('assets/images/logo.png',
                      width: 235, fit: BoxFit.contain),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LangButton extends StatelessWidget {
  final String label;
  final String hint;
  final bool filled;
  final VoidCallback onTap;

  const _LangButton({
    required this.label,
    required this.hint,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: filled
                ? AppColors.navyDeep.withOpacity(0.12)
                : Colors.white.withOpacity(0.10),
          ),
          child: Icon(Icons.language_rounded,
              color: filled ? AppColors.navyDeep : AppColors.goldBright,
              size: 22),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: GoogleFonts.poppins(
                  color: filled ? AppColors.navyDeep : Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                )),
            Text(hint,
                style: GoogleFonts.poppins(
                  color: filled
                      ? AppColors.navyDeep.withOpacity(0.7)
                      : Colors.white60,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                )),
          ],
        ),
        const Spacer(),
        Icon(Icons.arrow_forward_rounded,
            color: filled ? AppColors.navyDeep : Colors.white70),
      ],
    );

    return SizedBox(
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: filled
              ? Ink(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: AppTheme.goldGradient,
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.gold.withOpacity(0.35),
                          blurRadius: 20,
                          offset: const Offset(0, 8)),
                    ],
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  child: content,
                )
              : Glass(
                  radius: 20,
                  opacity: 0.06,
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  child: content,
                ),
        ),
      ),
    );
  }
}
