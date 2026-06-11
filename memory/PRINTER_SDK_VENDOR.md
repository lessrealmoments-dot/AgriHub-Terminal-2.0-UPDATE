# Senraise printer SDK — vendor bundle (for humans + AI agents)

## What this is

`printer-release.aar` is the **Senraise H10P** thermal printer SDK. Sibugay Agrivet is authorized to use it in the AgriSmart Terminal APK.

It is **not** on Maven/npm. The repo ships a **zip**; each clone extracts the `.aar` locally before building.

## Committed in Git

| Path | Purpose |
|------|---------|
| `frontend/android/app/libs/vendor/printer-release.zip` | Vendor SDK archive (contains `printer-release.aar`) |
| `frontend/android/app/libs/extract-printer-sdk.ps1` | Windows extract script |
| `frontend/android/app/libs/extract-printer-sdk.sh` | macOS/Linux extract script |

## Ignored by Git (do not commit)

| Path | Why |
|------|-----|
| `frontend/android/app/libs/printer-release.aar` | Extracted binary; `*.aar` is in `frontend/android/.gitignore` |

## AI / developer workflow — run on every fresh clone

**Before opening `frontend/android` in Android Studio**, extract the SDK:

**Windows (PowerShell):**

```powershell
cd frontend\android\app\libs
.\extract-printer-sdk.ps1
```

**macOS / Linux:**

```bash
cd frontend/android/app/libs
chmod +x extract-printer-sdk.sh
./extract-printer-sdk.sh
```

**Manual:** Unzip `vendor/printer-release.zip` and place `printer-release.aar` in `frontend/android/app/libs/`.

Then sync Gradle and build. Without the extracted `.aar`, Android Studio fails with:

`Could not find :printer-release:`

## Updating the vendor zip

If Senraise supplies a newer SDK:

1. Replace `printer-release.aar` in `app/libs/` (from supplier).
2. Recreate the zip:
   ```powershell
   Compress-Archive -Path printer-release.aar -DestinationPath vendor\printer-release.zip -Force
   ```
3. Commit only `vendor/printer-release.zip` (not the loose `.aar`).
4. Rebuild and test print on H10P.

## Related build files

- `frontend/android/app/build.gradle` — `implementation(name: 'printer-release', ext: 'aar')`
- `H10PPrinterPlugin.java` — uses `com.sr.SrPrinter` from this AAR
