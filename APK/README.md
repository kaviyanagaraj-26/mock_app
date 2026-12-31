# APK Install (Android)

## Direct installable APK
- https://github.com/kaviyanagaraj-26/mock_app/raw/main/APK/chariva.apk
- https://raw.githubusercontent.com/kaviyanagaraj-26/mock_app/main/APK/chariva.apk

## Important
- Do **NOT** use GitHub "Code > Download ZIP" (source code, not installable).
- Download chariva.apk above, then open it on your Android phone to install.
- If blocked, enable "Install unknown apps" for your browser/files app.

## Build details
- Built with: lutter build apk --release
- Source: uild/app/outputs/flutter-apk/app-release.apk -> APK/chariva.apk
- Package: com.chariva.app
- Signed: release keystore (APK Signature Scheme v2 verified)
- Min SDK: 24

GitHub Actions release (auto-built, direct .apk): https://github.com/kaviyanagaraj-26/mock_app/releases/latest/download/chariva.apk

## If install is blocked
- If an older CHARIVA APK was already installed with a different signing key, uninstall it once, then install this release.
- New releases use one consistent signing key (CI uses the same keystore via GitHub Secrets).
