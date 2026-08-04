/// Поддерживаемые языки приложения.
enum Lang { ru, kz }

/// Простая локализация без внешних пакетов.
class S {
  final Lang lang;
  const S(this.lang);

  bool get isRu => lang == Lang.ru;

  String get appTitle => isRu ? 'Путь чемпиона' : 'Жеңімпаз жолы';
  String get brandTitle => isRu ? 'ПУТЬ ЧЕМПИОНА' : 'ЖЕҢІМПАЗ ЖОЛЫ';
  String get brandSubtitle => isRu ? 'Психология спорта' : 'Спорт психологиясы';

  String get chooseLanguage =>
      isRu ? 'Выберите язык' : 'Тілді таңдаңыз';
  String get chooseCategory =>
      isRu ? 'Выберите категорию' : 'Санатты таңдаңыз';

  String get kazakhBtn => 'Қазақша';
  String get russianBtn => 'Русский';

  String get videosCount => isRu ? 'видео' : 'бейне';

  String videoLabel(int i) => isRu ? 'Видео $i' : '$i-бейне';

  String get watchOnYoutube =>
      isRu ? 'Смотреть на YouTube' : 'YouTube-те көру';

  String get comingSoon => isRu
      ? 'Скоро здесь появятся новые видео'
      : 'Жақында жаңа бейнелер қосылады';

  String get openError => isRu
      ? 'Не удалось открыть видео'
      : 'Бейнені ашу мүмкін болмады';

  String get changeLanguage =>
      isRu ? 'Сменить язык' : 'Тілді ауыстыру';

  String get videosTab => isRu ? 'Видео' : 'Бейне';
  String get questionsTab => isRu ? 'Вопросы' : 'Сұрақтар';
  String get topicsTab => isRu ? 'Тест' : 'Тест';
  String get emotionsTab => isRu ? 'Эмоции' : 'Эмоциялар';
  String get emotionsTitle => isRu
      ? 'Эмоции и ощущения в теле'
      : 'Эмоциялар және дене сезімдері';
  String get toEmotions =>
      isRu ? 'Перейти к эмоциям' : 'Эмоцияларға өту';
  String get finishTest => isRu ? 'Завершить тест' : 'Тесті аяқтау';
  String get next => isRu ? 'Далее' : 'Келесі';
  String get prev => isRu ? 'Назад' : 'Артқа';
  String get showResult => isRu ? 'Показать результат' : 'Нәтижені көрсету';
  String questionOf(int i, int n) =>
      isRu ? 'Вопрос $i из $n' : '$i-сұрақ, барлығы $n';
  String get pickAnswer =>
      isRu ? 'Выберите подходящую технику' : 'Сәйкес техниканы таңдаңыз';
  String get testPassed => isRu ? 'Тест пройден!' : 'Тест аяқталды!';
  String testPassedSub(int n) => isRu
      ? 'Вы разобрали $n ситуаций и выбрали техники. Раздел «Эмоции» открыт.'
      : 'Сіз $n жағдайды талдап, техникаларды таңдадыңыз. «Эмоциялар» бөлімі ашылды.';
  String get retakeTest => isRu ? 'Пройти заново' : 'Қайта өту';
  String get goodChoice =>
      isRu ? 'Хороший выбор — это рабочая техника' : 'Жақсы таңдау — жұмыс істейтін техника';
  String get goToTest => isRu ? 'Пройти тест' : 'Тестке өту';
  String get emotionsLocked => isRu
      ? 'Раздел «Эмоции и ощущения в теле» откроется после прохождения теста'
      : '«Эмоциялар және дене сезімдері» бөлімі тестен өткеннен кейін ашылады';
  String get questionsCount => isRu ? 'вопросов' : 'сұрақ';
  String get noQuestions => isRu
      ? 'Скоро здесь появятся вопросы и техники'
      : 'Жақында сұрақтар мен техникалар қосылады';

  String get poster => isRu ? 'Плакат' : 'Плакат';
  String get posterHint =>
      isRu ? 'Нажмите для увеличения' : 'Үлкейту үшін басыңыз';

  /// Плакат программы для выбранного языка.
  String get posterAsset =>
      isRu ? 'assets/images/poster_ru.jpg' : 'assets/images/poster_kz.jpg';
}
