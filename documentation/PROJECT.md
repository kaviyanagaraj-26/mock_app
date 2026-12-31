# CHARIVA Documentation

## Overview
CHARIVA is a Flutter (Dart) Android app for exploring traditional story characters.
It includes a C++ backend module/API and local SQLite storage.

## Features
- Indian cultural welcome screen + guest access
- Character list, search/filter, detail
- Stories per character
- Favorites & bookmarks (SQLite)
- Quiz and score tracking (SQLite)
- Responsive UI for phone/tablet

## Architecture
- Frontend: Flutter (`Source-Code/`)
- Native backend: C++ (`backend_cpp/`)
- DB: SQLite on-device (`chariva.db`)
