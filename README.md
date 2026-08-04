# Путь чемпиона / Жеңімпаз жолы

Flutter-приложение по мотивам Figma-макета «Психология спорта — Путь чемпиона».
Каталог видеоуроков по спортивной психологии, разбитый на 6 ролевых категорий,
с выбором языка (казахский / русский).

## Экраны
1. **Выбор языка** — логотип + кнопки «Қазақша» и «Русский».
2. **Меню категорий** — 6 карточек: Я спортсмен, Я тренер, Я родитель, Соперник,
   Напарник, Команда (у каждой свой цвет и иконка).
3. **Категория** — список видео с обложками YouTube; тап открывает ролик в
   приложении YouTube / браузере.

Дизайн переработан относительно чернового макета: премиум-тема «золото + тёмно-синий»,
обложки видео, кнопки play, скруглённые карточки, две локали.

## Как запустить

Нужен установленный **Flutter** (https://docs.flutter.dev/get-started/install/windows).
Проверить: `flutter doctor`.

Затем из этой папки:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1
flutter run
```

`setup.ps1` сам создаёт папки платформ (android/ios/web/windows) вокруг готового
кода в `lib/` и ставит зависимости. Для быстрой проверки без телефона:
`flutter run -d chrome`.

## Данные
Категории и ссылки лежат в [lib/data.dart](lib/data.dart) — там же легко
добавлять/менять видео. Русские категории заполнены полностью, казахские — по
одному видео (как в макете), остальное добавляется позже.

## Структура
```
lib/
  main.dart                  точка входа
  theme.dart                 цвета и тема
  l10n.dart                  строки RU/KZ
  data.dart                  категории и видео
  screens/
    language_screen.dart     выбор языка
    categories_screen.dart   меню категорий
    videos_screen.dart       список видео категории
  widgets/
    category_card.dart
    video_card.dart
```

## Примечание про открытие ссылок (Android)
Пакет `url_launcher` на Android 11+ требует блок `<queries>` в
`android/app/src/main/AndroidManifest.xml`. Если видео не открывается, добавь
внутрь `<manifest>`:

```xml
<queries>
  <intent>
    <action android:name="android.intent.action.VIEW" />
    <data android:scheme="https" />
  </intent>
</queries>
```
