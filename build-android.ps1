# WorkNPump Android Build Setup
# PowerShell script to configure and build Android APK

# WorkNPump Android Build Setup
# PowerShell script to configure and build Android APK

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "WorkNPump Android Build Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Find Android SDK
$androidSdk = "$env:LOCALAPPDATA\Android\Sdk"
if (Test-Path $androidSdk) {
    $env:ANDROID_HOME = $androidSdk
    Write-Host "✓ Found Android SDK: $androidSdk" -ForegroundColor Green
} else {
    Write-Host "✗ Android SDK not found at $androidSdk" -ForegroundColor Red
    Write-Host "  Please install Android Studio or set ANDROID_HOME manually" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Find Java
$javaPath = "C:\Program Files\Android\Android Studio\jre"
if (Test-Path $javaPath) {
    $env:JAVA_HOME = $javaPath
    Write-Host "✓ Found Java: $javaPath" -ForegroundColor Green
} else {
    Write-Host "✗ Java not found at common locations" -ForegroundColor Red
    Write-Host "  Setting up may still work if PATH is configured correctly" -ForegroundColor Yellow
}

# Set permanent environment variables
Write-Host ""
Write-Host "Setting environment variables..." -ForegroundColor Cyan
[Environment]::SetEnvironmentVariable("ANDROID_HOME", $env:ANDROID_HOME, "User")
if ($javaPath) {
    [Environment]::SetEnvironmentVariable("JAVA_HOME", $javaPath, "User")
}
Write-Host "Environment variables configured" -ForegroundColor Green

# Navigate to project
Push-Location "c:\my_ios_app"

# Verify Flutter setup
Write-Host ""
Write-Host "Verifying Flutter setup..." -ForegroundColor Cyan
flutter doctor

# Accept licenses
Write-Host ""
Write-Host "Accepting Android licenses..." -ForegroundColor Cyan
Write-Host "Note: You may be prompted to accept licenses. Type 'y' for each prompt." -ForegroundColor Yellow

# Clean and get dependencies
Write-Host ""
Write-Host "Preparing build..." -ForegroundColor Cyan
flutter clean
flutter pub get

# Build APK
Write-Host ""
Write-Host "Building APK..." -ForegroundColor Cyan
Write-Host "This may take several minutes..." -ForegroundColor Yellow

flutter build apk --release

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✓ APK Build Successful!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    $apkPath = "build\app\outputs\flutter-apk\app-release.apk"
    Write-Host "Output: $apkPath" -ForegroundColor Green
    
    # Show next steps
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "1. Transfer APK to Android device" -ForegroundColor White
    Write-Host "2. Install: adb install app-release.apk" -ForegroundColor White
    Write-Host "3. Or upload to Google Play Console for distribution" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "Build failed. Check error messages above." -ForegroundColor Red
}

Pop-Location
Write-Host ""
Read-Host "Press Enter to exit"
