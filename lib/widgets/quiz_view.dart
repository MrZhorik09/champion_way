import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n.dart';
import '../theme.dart';
import '../topics_data.dart';

/// Интерактивный тест: вопрос за вопросом, выбор техники, экран результата.
class QuizView extends StatefulWidget {
  final List<Topic> topics;
  final Color accent;
  final Lang lang;
  final VoidCallback onCompleted; // открыть «Эмоции»

  const QuizView({
    super.key,
    required this.topics,
    required this.accent,
    required this.lang,
    required this.onCompleted,
  });

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  int _i = 0;
  final Map<int, int> _answers = {};
  bool _finished = false;

  S get s => S(widget.lang);
  int get n => widget.topics.length;

  @override
  Widget build(BuildContext context) {
    if (_finished) return _result();

    final topic = widget.topics[_i];
    final selected = _answers[_i];
    final accent = widget.accent;

    return Column(
      children: [
        // Прогресс.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.questionOf(_i + 1, n),
                  style: GoogleFonts.poppins(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  )),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (_i + 1) / n,
                  minHeight: 6,
                  backgroundColor: Colors.white.withOpacity(0.12),
                  valueColor: AlwaysStoppedAnimation(accent),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            children: [
              // Ситуация.
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: accent.withOpacity(0.5)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(topic.title,
                        style: GoogleFonts.poppins(
                          color: accent,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        )),
                    const SizedBox(height: 6),
                    Text(topic.question,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          height: 1.3,
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(s.pickAnswer,
                  style: GoogleFonts.poppins(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  )),
              const SizedBox(height: 8),
              for (int a = 0; a < topic.answers.length; a++)
                _option(a, topic.answers[a], selected, accent),
            ],
          ),
        ),
        // Навигация.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Row(
            children: [
              if (_i > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => _i--),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(color: Colors.white.withOpacity(0.3)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(s.prev,
                        style:
                            GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  ),
                ),
              if (_i > 0) const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: _primaryBtn(
                  label: _i == n - 1 ? s.showResult : s.next,
                  enabled: selected != null,
                  onTap: () {
                    if (_i == n - 1) {
                      setState(() => _finished = true);
                    } else {
                      setState(() => _i++);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _option(int a, String text, int? selected, Color accent) {
    final isSel = selected == a;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => setState(() => _answers[_i] = a),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: isSel
                  ? accent.withOpacity(0.20)
                  : Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSel ? accent : Colors.white.withOpacity(0.12),
                width: isSel ? 2 : 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSel ? accent : Colors.white.withOpacity(0.12),
                  ),
                  child: Icon(
                    isSel ? Icons.check_rounded : null,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(text,
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(isSel ? 0.95 : 0.8),
                        fontSize: 13.5,
                        height: 1.35,
                        fontWeight: isSel ? FontWeight.w600 : FontWeight.w400,
                      )),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _result() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppTheme.goldGradient,
                boxShadow: [
                  BoxShadow(
                      color: AppColors.gold.withOpacity(0.4),
                      blurRadius: 26,
                      spreadRadius: 2),
                ],
              ),
              child: const Icon(Icons.emoji_events_rounded,
                  color: AppColors.navyDeep, size: 52),
            ),
            const SizedBox(height: 20),
            Text(s.testPassed,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                )),
            const SizedBox(height: 10),
            Text('$n / $n',
                style: GoogleFonts.poppins(
                  color: AppColors.goldBright,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                )),
            const SizedBox(height: 10),
            Text(s.testPassedSub(n),
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                  height: 1.4,
                )),
            const SizedBox(height: 24),
            _primaryBtn(
              label: s.toEmotions,
              enabled: true,
              icon: Icons.favorite_rounded,
              onTap: widget.onCompleted,
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => setState(() {
                _finished = false;
                _i = 0;
                _answers.clear();
              }),
              child: Text(s.retakeTest,
                  style: GoogleFonts.poppins(
                      color: Colors.white70, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _primaryBtn({
    required String label,
    required bool enabled,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: enabled ? onTap : null,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: AppTheme.goldGradient,
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: AppColors.navyDeep, size: 19),
                  const SizedBox(width: 8),
                ],
                Text(label,
                    style: GoogleFonts.poppins(
                      color: AppColors.navyDeep,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
