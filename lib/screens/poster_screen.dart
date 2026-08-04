import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n.dart';
import '../theme.dart';

/// Полноэкранный просмотр плаката программы с зумом.
class PosterScreen extends StatelessWidget {
  final Lang lang;
  const PosterScreen({super.key, required this.lang});

  @override
  Widget build(BuildContext context) {
    final s = S(lang);
    return Scaffold(
      backgroundColor: AppColors.navyDeep,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 16, 8),
              child: Row(
                children: [
                  Material(
                    color: Colors.white.withOpacity(0.12),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.of(context).pop(),
                      child: const Padding(
                        padding: EdgeInsets.all(9),
                        child: Icon(Icons.close_rounded,
                            color: Colors.white, size: 22),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    s.poster,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.zoom_in_rounded,
                      color: Colors.white.withOpacity(0.6), size: 22),
                ],
              ),
            ),
            Expanded(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 5,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(s.posterAsset, fit: BoxFit.contain),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
