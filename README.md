# CHARIVA - Traditional Story Characters

Flutter (Dart) Android app for exploring traditional story characters from Indian mythology, folklore, epics, and world cultures.

## Features
- Indian cultural welcome screen + guest access (no login)
- Premium dashboard: search, categories, featured, recent stories
- Character profiles: image/emoji, origin, era, background, cultural significance, facts, stories
- Search by name/origin/story/keyword + category filters
- Favorites & bookmarks saved offline (SQLite)
- Interactive MCQ quiz with validation, score, feedback, history
- Guest profile & settings
- Responsive UI (phone/tablet), offline-first

## Tech
- Frontend: Flutter (Dart) - `Source-Code/`
- Native backend module: C++ - `backend_cpp/`
- REST API (C++): `backend_cpp/chariva_api.cpp` (characters/stories/favorites/bookmarks/quizzes/scores)
- Database: SQLite (on-device) - `chariva.db`

## Project Structure
- `Source-Code/` Flutter app
- `backend_cpp/` C++ backend + REST API
- `backend/` backend notes
- `database/` DB schema notes
- `assets/` icon/images
- `android/` Android notes
- `documentation/` docs
- `APK/` release APK

## Setup
```bash
cd Source-Code
flutter pub get
flutter run
```

## Build APK
```bash
cd Source-Code
flutter build apk --release
```
Output: `Source-Code/build/app/outputs/flutter-apk/app-release.apk` (copied to `APK/`)

## Backend (optional)
```bash
cd backend_cpp
g++ chariva_api.cpp -lsqlite3 -lpthread -o chariva_api   # needs cpp-httplib + nlohmann/json
./chariva_api
```
Backend URL (production config): `https://chariva-api.example.com` (set via `--dart-define=API_BASE=<url>`). App works fully offline without backend.

## Run Scripts
- `START_BACKEND.bat` - start C++ backend
- `START_FRONTEND.bat` - run Flutter app
- `START_APP.bat` - start both
- `STOP_APP.bat` - stop processes

## APK
- Repo APK: `APK/chariva.apk` (also `APK/app.apk`, `app_apk/app.apk`)
- Direct download (GitHub): https://github.com/kaviyanagaraj-26/mock_app/raw/main/APK/chariva.apk

## Screenshots
See `assets/screenshots/` (add device screenshots after running).

## Backend URL (Production)
- Default API base (configurable): https://chariva-api.example.com
- APK works offline-first (SQLite). For hosted HTTPS backend build with: flutter build apk --release --dart-define=API_BASE=https://<your-https-domain>
- C++ REST source: backend_cpp/chariva_api.cpp


Direct raw APK (installable): https://raw.githubusercontent.com/kaviyanagaraj-26/mock_app/main/APK/chariva.apk
(Do not use Code>Download ZIP for installing.)

GitHub Actions release (auto-built, direct .apk): https://github.com/kaviyanagaraj-26/mock_app/releases/latest/download/chariva.apk
