# setup.ps1 — генерирует платформенные папки (android/ios/web/windows)
# вокруг готового кода в lib/ и pubspec.yaml, затем ставит зависимости.
#
# Запуск (из папки champion_way):
#   powershell -ExecutionPolicy Bypass -File .\setup.ps1

$ErrorActionPreference = "Stop"

# Проверяем, что Flutter доступен.
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    Write-Host "Flutter не найден в PATH. Установи Flutter и повтори." -ForegroundColor Red
    Write-Host "Гайд: https://docs.flutter.dev/get-started/install/windows"
    exit 1
}

Write-Host "1/4  Резервирую мой код (lib/, pubspec.yaml)..." -ForegroundColor Cyan
$backup = ".\_src_backup"
if (Test-Path $backup) { Remove-Item $backup -Recurse -Force }
New-Item -ItemType Directory -Path $backup | Out-Null
Copy-Item ".\pubspec.yaml" "$backup\pubspec.yaml" -Force
Copy-Item ".\lib" "$backup\lib" -Recurse -Force

Write-Host "2/4  Генерирую платформенные папки (flutter create)..." -ForegroundColor Cyan
flutter create --project-name champion_way --org com.satzhanova --platforms=android,ios,web,windows .

Write-Host "3/4  Возвращаю мой код поверх шаблона..." -ForegroundColor Cyan
Copy-Item "$backup\pubspec.yaml" ".\pubspec.yaml" -Force
Remove-Item ".\lib" -Recurse -Force
Copy-Item "$backup\lib" ".\lib" -Recurse -Force
Remove-Item $backup -Recurse -Force

Write-Host "4/4  Устанавливаю зависимости (flutter pub get)..." -ForegroundColor Cyan
flutter pub get

Write-Host ""
Write-Host "Готово! Запусти приложение:" -ForegroundColor Green
Write-Host "  flutter run              # выбрать устройство/эмулятор"
Write-Host "  flutter run -d chrome    # быстро проверить в браузере"
