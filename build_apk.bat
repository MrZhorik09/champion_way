@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo   "Put Chempiona" - CLEAN build release APK
echo ============================================
echo.
echo [1/4] flutter clean (clearing old build)...
call flutter clean            1>  "%~dp0build_log.txt" 2>&1
echo [2/4] flutter pub get...
call flutter pub get          1>> "%~dp0build_log.txt" 2>&1
echo [3/4] Building APK (several minutes)...
call flutter build apk --release  1>> "%~dp0build_log.txt" 2>&1
echo [4/4] Copying APK to Desktop...
set "SRC=build\app\outputs\flutter-apk\app-release.apk"
set "DST=%USERPROFILE%\Desktop\PutChempiona.apk"
if exist "%SRC%" (
  copy /Y "%SRC%" "%DST%" >nul
  echo.
  echo =========== DONE! ===========
  echo Fresh APK on Desktop:
  echo   %DST%
  explorer /select,"%DST%"
) else (
  echo.
  echo BUILD FAILED. Open build_log.txt in this folder and send it to Claude.
)
echo.
pause
