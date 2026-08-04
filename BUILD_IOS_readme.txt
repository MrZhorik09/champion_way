СБОРКА iOS-ВЕРСИИ "Путь чемпиона" НА MAC
=========================================

ЧТО УСТАНОВИТЬ НА MAC:
1) Xcode        — из Mac App Store (обязательно; после установки один раз запустить).
2) Flutter      — https://docs.flutter.dev/get-started/install/macos
3) CocoaPods    — в терминале:  sudo gem install cocoapods
Проверка:        flutter doctor   (должны быть галочки у Flutter и Xcode)

СБОРКА / ЗАПУСК:
    cd champion_way
    flutter pub get

  A) Запустить в СИМУЛЯТОРЕ (просто посмотреть, бесплатно):
        open -a Simulator
        flutter run

  B) Запустить на РЕАЛЬНОМ iPhone (кабель, бесплатный Apple ID = 7 дней):
        open ios/Runner.xcworkspace
        # в Xcode: Runner -> Signing & Capabilities -> Team = свой Apple ID
        # если Bundle Identifier занят, поменять com.satzhanova.champion_way на свой
        flutter run --release

  C) Собрать IPA (для TestFlight / раздачи — нужен Apple Developer $99):
        flutter build ipa
        # результат: build/ios/ipa/*.ipa

ПРИМЕЧАНИЯ:
- Иконка приложения и весь функционал уже в проекте.
- Видео на iOS открываются системным браузером (url_launcher); Android-специфичный
  код (нативный intent) на iOS просто не используется, ошибок не даёт.
- Шрифты (google_fonts) и обложки видео грузятся из интернета — нужен доступ в сеть.

Если при сборке будет ошибка — пришлите текст ошибки, помогу.
