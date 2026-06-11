# Extract Senraise H10P printer SDK into this libs folder for Gradle.
# Run from anywhere:  .\extract-printer-sdk.ps1
# Or from repo root:  .\frontend\android\app\libs\extract-printer-sdk.ps1

$ErrorActionPreference = 'Stop'
$libsDir = $PSScriptRoot
$zip = Join-Path $libsDir 'vendor\printer-release.zip'
$dest = Join-Path $libsDir 'printer-release.aar'

if (-not (Test-Path $zip)) {
    Write-Error "Missing vendor zip: $zip"
    exit 1
}

if (Test-Path $dest) {
    Write-Host "Already present: $dest"
    exit 0
}

$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("printer-sdk-" + [guid]::NewGuid().ToString())
New-Item -ItemType Directory -Path $tmp -Force | Out-Null
try {
    Expand-Archive -Path $zip -DestinationPath $tmp -Force
    $aar = Get-ChildItem -Path $tmp -Filter 'printer-release.aar' -Recurse | Select-Object -First 1
    if (-not $aar) {
        Write-Error "printer-release.aar not found inside zip"
        exit 1
    }
    Copy-Item -Path $aar.FullName -Destination $dest -Force
    Write-Host "Extracted -> $dest"
} finally {
    Remove-Item -Path $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
