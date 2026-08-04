import 'package:flutter/material.dart';
import 'l10n.dart';
import 'theme.dart';
import 'video_titles.dart';

/// Одно видео. Хранит полный YouTube-URL, из него вычисляет id и обложку.
class VideoItem {
  final String url;
  const VideoItem(this.url);

  String get id => Uri.tryParse(url.trim())?.queryParameters['v'] ?? '';

  /// Обложка видео с серверов YouTube (hqdefault всегда существует).
  String get thumbnail => 'https://img.youtube.com/vi/$id/hqdefault.jpg';

  /// Реальное название ролика с YouTube (или пусто, если не найдено).
  String get title => kVideoTitles[id] ?? '';
}

/// Категория с видеоуроками на двух языках.
class Category {
  final String key;
  final String ru;
  final String kz;
  final Color color;
  final IconData icon;
  final List<VideoItem> ruVideos;
  final List<VideoItem> kzVideos;

  const Category({
    required this.key,
    required this.ru,
    required this.kz,
    required this.color,
    required this.icon,
    required this.ruVideos,
    required this.kzVideos,
  });

  /// Путь к иллюстрации категории (извлечена из макета Figma).
  String get asset => 'assets/icons/$key.png';

  String title(Lang lang) => lang == Lang.ru ? ru : kz;
  List<VideoItem> videos(Lang lang) => lang == Lang.ru ? ruVideos : kzVideos;
}

/// «Эмоции и ощущения в теле» — общий видео-раздел (третья «линия» из макета).
const List<String> kEmotionsRu = [
  'https://www.youtube.com/watch?v=-uiUVSySfk4',
  'https://www.youtube.com/watch?v=t9u1YlI-UmM',
  'https://www.youtube.com/watch?v=Apzf9AcjIo8&t=3s',
  'https://www.youtube.com/watch?v=5lqGiw2mptU',
  'https://www.youtube.com/watch?v=NBBo1UoUmyw&t=11s',
  'https://www.youtube.com/watch?v=HTZoVJ-9yWs',
  'https://www.youtube.com/watch?v=jKufF1HOxV8',
  'https://www.youtube.com/watch?v=uc0g0zrjQJQ',
  'https://www.youtube.com/watch?v=id-T73J6aJE',
];
const List<String> kEmotionsKz = [
  'https://www.youtube.com/watch?v=GcdcfOnbgZM&t=7s',
  'https://www.youtube.com/watch?v=yYEuvvZ1OmI&t=29s',
  'https://www.youtube.com/watch?v=wcVvNaftInM',
  'https://www.youtube.com/watch?v=mT9K5V20Y1M',
  'https://www.youtube.com/watch?v=a8pzXnVyUU4',
  'https://www.youtube.com/watch?v=kqOT2N6NhqU',
  'https://www.youtube.com/watch?v=Qi3tCSaKJhE',
  'https://www.youtube.com/watch?v=YXaXLETxDBQ',
  'https://www.youtube.com/watch?v=z3oyHHFb-Jg',
];

List<VideoItem> emotionsVideos(Lang lang) =>
    (lang == Lang.ru ? kEmotionsRu : kEmotionsKz)
        .map((u) => VideoItem(u))
        .toList();

/// Все категории приложения (данные из макета Figma).
const List<Category> kCategories = [
  Category(
    key: 'athlete',
    ru: 'Я спортсмен',
    kz: 'Мен — спортшымын',
    color: AppColors.athlete,
    icon: Icons.directions_run,
    ruVideos: [
      VideoItem('https://www.youtube.com/watch?v=Yai3a6BZtAs&t=2s'),
      VideoItem('https://www.youtube.com/watch?v=SW4sG255xCU&t=18s'),
      VideoItem('https://www.youtube.com/watch?v=H6GT7sqLP1I&t=64s'),
      VideoItem('https://www.youtube.com/watch?v=L0xAeUdM574&t=4s'),
      VideoItem('https://www.youtube.com/watch?v=5BHz2556nLk&t=3s'),
      VideoItem('https://www.youtube.com/watch?v=1fTfN0ubmJI&t=38s'),
      VideoItem('https://www.youtube.com/watch?v=D_nuLmkow-M&t=56s'),
      VideoItem('https://www.youtube.com/watch?v=GeCN_inU05A&t=17s'),
    ],
    kzVideos: [
      VideoItem('https://www.youtube.com/watch?v=nIJaeBHcMBM&t=9s'),
    ],
  ),
  Category(
    key: 'coach',
    ru: 'Я — тренер',
    kz: 'Мен — жаттықтырушы',
    color: AppColors.coach,
    icon: Icons.sports,
    ruVideos: [
      VideoItem('https://www.youtube.com/watch?v=SAib8JbXY_U&t=11s'),
      VideoItem('https://www.youtube.com/watch?v=1Fa9KUe-70Q'),
      VideoItem('https://www.youtube.com/watch?v=h9ky88d-vJ8&t=2s'),
      VideoItem('https://www.youtube.com/watch?v=aTmmPEsEpzM'),
      VideoItem('https://www.youtube.com/watch?v=Ub5sEjXEttc'),
      VideoItem('https://www.youtube.com/watch?v=62wWIrQAsn0'),
      VideoItem('https://www.youtube.com/watch?v=Dx_eA-IBGy4'),
    ],
    kzVideos: [
      VideoItem('https://www.youtube.com/watch?v=70VcShxs5pw&t=4s'),
    ],
  ),
  Category(
    key: 'parent',
    ru: 'Я — родитель',
    kz: 'Мен — ата-ана',
    color: AppColors.parent,
    icon: Icons.family_restroom,
    ruVideos: [
      VideoItem('https://www.youtube.com/watch?v=lEyXhi_X4SM&t=56s'),
      VideoItem('https://www.youtube.com/watch?v=A09OZnV9Y88'),
      VideoItem('https://www.youtube.com/watch?v=XZGcyuwLxwg&t=27s'),
      VideoItem('https://www.youtube.com/watch?v=gCzqKDlFpZA'),
      VideoItem('https://www.youtube.com/watch?v=Ltc0fGTtRIg'),
      VideoItem('https://www.youtube.com/watch?v=jfRNih_b0Yo'),
      VideoItem('https://www.youtube.com/watch?v=VmAmjGtVyFg'),
    ],
    kzVideos: [
      VideoItem('https://www.youtube.com/watch?v=Od5rZOxAvLs'),
    ],
  ),
  Category(
    key: 'rival',
    ru: 'Соперник',
    kz: 'Мен — қарсылас',
    color: AppColors.rival,
    icon: Icons.sports_kabaddi,
    ruVideos: [
      VideoItem('https://www.youtube.com/watch?v=QNhz9X9kRgI'),
      VideoItem('https://www.youtube.com/watch?v=ENthSf9S5II'),
      VideoItem('https://www.youtube.com/watch?v=BH28GIWjaXc'),
      VideoItem('https://www.youtube.com/watch?v=I0RLC3ZNe0Y'),
      VideoItem('https://www.youtube.com/watch?v=cfaDHjRERSA'),
      VideoItem('https://www.youtube.com/watch?v=LP1RhWRjW9I'),
      VideoItem('https://www.youtube.com/watch?v=vye--dbrt9E'),
    ],
    kzVideos: [
      VideoItem('https://www.youtube.com/watch?v=TINNwfjyQMQ'),
    ],
  ),
  Category(
    key: 'partner',
    ru: 'Напарник',
    kz: 'Мен — серіктес',
    color: AppColors.partner,
    icon: Icons.handshake,
    ruVideos: [
      VideoItem('https://www.youtube.com/watch?v=j-HTjgQ2ta4&t=10s'),
      VideoItem('https://www.youtube.com/watch?v=swgA7CrfgHQ'),
      VideoItem('https://www.youtube.com/watch?v=6PbaZ12783I'),
      VideoItem('https://www.youtube.com/watch?v=RJF8DkqsNx4'),
      VideoItem('https://www.youtube.com/watch?v=UrwBZVrUSbo'),
      VideoItem('https://www.youtube.com/watch?v=0o1cnGMmVNw'),
      VideoItem('https://www.youtube.com/watch?v=R9_jbYkdIac'),
      VideoItem('https://www.youtube.com/watch?v=2cKgv-5IC40'),
    ],
    kzVideos: [
      VideoItem('https://www.youtube.com/watch?v=hISX1HsZnTc'),
    ],
  ),
  Category(
    key: 'team',
    ru: 'Команда',
    kz: 'Мен — команда',
    color: AppColors.team,
    icon: Icons.diversity_3,
    ruVideos: [
      VideoItem('https://www.youtube.com/watch?v=QtY2gq5xC1k&t=12s'),
      VideoItem('https://www.youtube.com/watch?v=2EAi_4SYQHU'),
      VideoItem('https://www.youtube.com/watch?v=CBo96QlTWp4&t=7s'),
      VideoItem('https://www.youtube.com/watch?v=T-Mnj_VLcxY'),
      VideoItem('https://www.youtube.com/watch?v=QykEgKILpzY'),
      VideoItem('https://www.youtube.com/watch?v=Gi-2toQ1wyk'),
      VideoItem('https://www.youtube.com/watch?v=m13u91bNp2g'),
      VideoItem('https://www.youtube.com/watch?v=ZxSf5Qs33QE'),
    ],
    kzVideos: [
      VideoItem('https://www.youtube.com/watch?v=hhU_LzSJSRY'),
    ],
  ),
];
