@echo off
cd /d "%~dp0"
echo ============================================
echo   Creating upload keystore for Google Play
echo ============================================
echo.
set "KT=C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe"
set "KS=android\app\upload-keystore.jks"
set "PW=Champion_2026"

if not exist "%KT%" (
  echo keytool not found: %KT%
  pause
  exit /b
)
if exist "%KS%" (
  echo Keystore already exists: %KS%
  echo Nothing to do.
  pause
  exit /b
)

"%KT%" -genkeypair -v -keystore "%KS%" -alias upload -keyalg RSA -keysize 2048 -validity 10000 -storepass %PW% -keypass %PW% -dname "CN=SATEMIROVA SPORT PSY, OU=Mobile, O=SATEMIROVA, L=Astana, C=KZ"

if not exist "%KS%" (
  echo FAILED to create keystore.
  pause
  exit /b
)
> android\key.properties echo storePassword=%PW%
>> android\key.properties echo keyPassword=%PW%
>> android\key.properties echo keyAlias=upload
>> android\key.properties echo storeFile=upload-keystore.jks
echo.
echo DONE. Keep android\app\upload-keystore.jks SAFE (needed for updates).
echo Password: %PW%
pause
