Senraise H10P printer SDK (printer-release.aar)
================================================

AUTHORIZED: Sibugay Agrivet may use this SDK in the AgriSmart Terminal APK.

The .aar is NOT committed to Git (*.aar is gitignored). The repo includes:

  vendor/printer-release.zip     <- committed vendor bundle
  extract-printer-sdk.ps1          <- Windows: run this after clone
  extract-printer-sdk.sh           <- macOS/Linux: run this after clone

AFTER EVERY FRESH CLONE (before Android Studio build):

  Windows:
    cd frontend\android\app\libs
    .\extract-printer-sdk.ps1

  macOS/Linux:
    cd frontend/android/app/libs
    ./extract-printer-sdk.sh

This creates printer-release.aar in this folder. Gradle needs it at:

  android/app/libs/printer-release.aar

See also: memory/PRINTER_SDK_VENDOR.md and frontend/ANDROID_BUILD_GUIDE.md
