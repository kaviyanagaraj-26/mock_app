# Setup Instructions

## Prerequisites
- Flutter SDK (stable)
- Android SDK / Android Studio
- (Optional) g++ for C++ backend

## Run App
1. cd Source-Code
2. lutter pub get
3. lutter run

## Build Release APK
1. cd Source-Code
2. lutter build apk --release
3. APK: uild/app/outputs/flutter-apk/app-release.apk

## Configure Production Backend
App defaults to offline-first SQLite. To use hosted C++ REST API:
`
flutter run --dart-define=API_BASE=https://your-backend.example.com
flutter build apk --release --dart-define=API_BASE=https://your-backend.example.com
`

## Backend (C++)
See ackend_cpp/README.md and ackend_cpp/chariva_api.cpp.
