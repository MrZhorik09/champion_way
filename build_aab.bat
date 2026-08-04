@echo off
cd /d "%~dp0"
echo ============================================
echo   "Put Chempiona" - build AAB for Google Play
echo ============================================
echo.
if not exist "android\key.properties" goto NOKEY
echo [1/3] flutter clean...
call flutter clean            1>  "%~dp0build_log.txt" 2>&1
echo [2/3] flutter pub get...
call flutter pub get          1>> "%~dp0build_log.txt" 2>&1
echo [3/3] Building App Bundle (several minutes)...
call flutter build appbundle --release  1>> "%~dp0build_log.txt" 2>&1
set "SRC=build\app\outputs\bundle\release\app-release.aab"
set "DST=%USERPROFILE%\Desktop\PutChempiona.aab"
if not exist "%SRC%" goto FAIL
copy /Y "%SRC%" "%DST%" >nul
echo.
echo =========== DONE! ===========
echo AAB for Google Play on Desktop:
echo   %DST%
explorer /select,"%DST%"
goto END
:NOKEY
echo No signing key found. Run make_keystore.bat first.
goto END
:FAIL
echo.
echo BUILD FAILED. Open build_log.txt in this folder and send it to Claude.
:END
echo.
pause
