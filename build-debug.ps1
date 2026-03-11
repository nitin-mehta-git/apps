#!/usr/bin/env pwsh

# Set Java environment
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
$env:Path = "$env:JAVA_HOME\bin;$env:Path"

Write-Host "Java version:"
java -version

Write-Host "`nStarting Flutter build..."
cd c:\my_ios_app

# Clean and rebuild
flutter clean
flutter pub get

Write-Host "`nBuilding APK..."
flutter build apk --debug

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n[SUCCESS] Build successful!"
    Get-ChildItem -Path "build\app\outputs\apk\debug" -Filter "*.apk"
} else {
    Write-Host "`n[ERROR] Build failed with exit code $LASTEXITCODE"
}
