@echo off
REM WorkNPump Android Build Setup
REM This script configures Android build environment and builds the APK

echo.
echo ========================================
echo WorkNPump Android Build Setup
echo ========================================
echo.

REM Find Android SDK path
if exist "%LOCALAPPDATA%\Android\Sdk" (
    set ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk
    echo Found Android SDK at: %ANDROID_HOME%
) else (
    echo Android SDK not found in default location
    echo Please install Android Studio or set ANDROID_HOME environment variable
    pause
    exit /b 1
)

REM Find Java path (from Android Studio)
if exist "C:\Program Files\Android\Android Studio\jre" (
    set JAVA_HOME=C:\Program Files\Android\Android Studio\jre
    echo Found Java at: %JAVA_HOME%
) else if exist "C:\Program Files\Java\jdk-11" (
    set JAVA_HOME=C:\Program Files\Java\jdk-11
    echo Found Java at: %JAVA_HOME%
) else (
    echo Java not found. Please install Java Development Kit
    pause
    exit /b 1
)

REM Set environment variables
setx ANDROID_HOME %ANDROID_HOME%
setx JAVA_HOME %JAVA_HOME%
setx PATH %PATH%;%JAVA_HOME%\bin;%ANDROID_HOME%\tools;%ANDROID_HOME%\platform-tools

echo.
echo Environment variables configured.
echo ANDROID_HOME=%ANDROID_HOME%
echo JAVA_HOME=%JAVA_HOME%
echo.

REM Navigate to project
cd /d c:\my_ios_app

REM Verify setup
echo.
echo Verifying Flutter setup...
flutter doctor

REM Accept Android licenses
echo.
echo Accepting Android licenses...
echo y | flutter doctor --android-licenses

echo.
echo Setup complete! Now building APK...
echo.

REM Build APK
flutter build apk --release

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo APK Build Successful!
    echo ========================================
    echo Output: %cd%\build\app\outputs\flutter-apk\app-release.apk
    echo.
) else (
    echo.
    echo Build failed. Check error messages above.
    echo.
)

pause
