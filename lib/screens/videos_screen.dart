import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data.dart';
import '../link_launcher.dart';
import '../l10n.dart';
import '../topics_data.dart';
import '../theme.dart';
import '../widgets/video_card.dart';
import '../widgets/quiz_view.dart';

/// Экран категории: вкладки «Видео», «Тест» и «Эмоции».
/// Раздел «Эмоции» открывается только после прохождения теста.
class VideosScreen extends StatefulWidget {
  final Category category;
  final Lang lang;

  const VideosScreen({super.key, required this.category, required this.lang});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  bool _testDone = false;

  Category get category => widget.category;
  Lang get lang => widget.lang;

  List<Topic> _topics() {
    final map = lang == Lang.ru ? kTopicsRu : kTopicsKz;
    return map[category.key] ?? const [];
  }

  Future<void> _openVideo(BuildContext context, VideoItem video) async {
    final ok = await openExternalUrl(video.url);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(S(lang).openError)));
    }
  }

  Tab _tab(IconData icon, String label, int? count) {
    return Tab(
      height: 44,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 5),
          Text(count != null ? '$label · $count' : label),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S(lang);
    final videos = category.videos(lang);
    final topics = _topics();
    final emotions = emotionsVideos(lang);
    final color = category.color;
    final dark = Color.lerp(color, Colors.black, 0.5)!;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: AppBackground(
          glows: [color, AppColors.navyLight],
          child: Column(
            children: [
              // Цветная шапка категории.
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [color, dark],
                  ),
                  borderRadius:
                      const BorderRadius.vertical(bottom: Radius.circular(26)),
                  boxShadow: [
                    BoxShadow(
                        color: color.withOpacity(0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 8)),
                  ],
                ),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 16, 16),
                    child: Row(
                      children: [
                        Material(
                          color: Colors.white.withOpacity(0.16),
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => Navigator.of(context).pop(),
                            child: const Padding(
                              padding: EdgeInsets.all(9),
                              child: Icon(Icons.arrow_back_rounded,
                                  color: Colors.white, size: 22),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            category.title(lang),
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Hero(
                          tag: 'cat_${category.key}',
                          child: Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.9),
                                  width: 2.5),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.18),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3)),
                              ],
                            ),
                            child: Center(
                              child: FractionallySizedBox(
                                widthFactor: 0.62,
                                heightFactor: 0.62,
                                child: Image.asset(category.asset,
                                    fit: BoxFit.contain),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Вкладки.
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Material(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(14),
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: AppTheme.goldGradient,
                    ),
                    labelColor: AppColors.navyDeep,
                    unselectedLabelColor: Colors.white70,
                    labelStyle: GoogleFonts.poppins(
                        fontSize: 13.5, fontWeight: FontWeight.w700),
                    tabs: [
                      _tab(Icons.play_circle_fill_rounded, s.videosTab,
                          videos.length),
                      _tab(Icons.quiz_rounded, s.topicsTab, topics.length),
                      _tab(
                          _testDone
                              ? Icons.favorite_rounded
                              : Icons.lock_rounded,
                          s.emotionsTab,
                          null),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    // Видео.
                    videos.isEmpty
                        ? _Empty(
                            icon: Icons.video_library_outlined,
                            message: s.comingSoon)
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                            itemCount: videos.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, i) => VideoCard(
                              video: videos[i],
                              label: s.videoLabel(i + 1),
                              accent: color,
                              onTap: () => _openVideo(context, videos[i]),
                            ),
                          ),
                    // Тест — интерактивный квиз.
                    topics.isEmpty
                        ? _Empty(
                            icon: Icons.quiz_outlined, message: s.noQuestions)
                        : Builder(
                            builder: (ctx) => QuizView(
                              topics: topics,
                              accent: color,
                              lang: lang,
                              onCompleted: () {
                                setState(() => _testDone = true);
                                DefaultTabController.of(ctx).animateTo(2);
                              },
                            ),
                          ),
                    // Эмоции — закрыто до прохождения теста.
                    _testDone
                        ? _EmotionsList(
                            title: s.emotionsTitle,
                            emotions: emotions,
                            color: color,
                            onOpen: (v) => _openVideo(context, v),
                            labelFor: (i) => s.videoLabel(i + 1),
                          )
                        : _LockedEmotions(
                            message: s.emotionsLocked,
                            action: s.goToTest,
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

class _EmotionsList extends StatelessWidget {
  final String title;
  final List<VideoItem> emotions;
  final Color color;
  final void Function(VideoItem) onOpen;
  final String Function(int) labelFor;
  const _EmotionsList({
    required this.title,
    required this.emotions,
    required this.color,
    required this.onOpen,
    required this.labelFor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 2),
          child: Row(
            children: [
              Icon(Icons.favorite_rounded, color: color, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: emotions.isEmpty
              ? _Empty(
                  icon: Icons.favorite_border_rounded,
                  message: 'Скоро')
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                  itemCount: emotions.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, i) => VideoCard(
                    video: emotions[i],
                    label: labelFor(i),
                    accent: color,
                    onTap: () => onOpen(emotions[i]),
                  ),
                ),
        ),
      ],
    );
  }
}

/// Заглушка «раздел закрыт» с замком.
class _LockedEmotions extends StatelessWidget {
  final String message;
  final String action;
  const _LockedEmotions({required this.message, required this.action});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
                border: Border.all(color: AppColors.gold.withOpacity(0.5)),
              ),
              child: const Icon(Icons.lock_rounded,
                  color: AppColors.goldBright, size: 40),
            ),
            const SizedBox(height: 18),
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 15.5,
                color: Colors.white.withOpacity(0.85),
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () => DefaultTabController.of(context).animateTo(1),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.goldBright,
                side: BorderSide(color: AppColors.gold.withOpacity(0.7)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: Text(action,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  final IconData icon;
  final String message;
  const _Empty({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 60, color: Colors.white.withOpacity(0.4)),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.white.withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
