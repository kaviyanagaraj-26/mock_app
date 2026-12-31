# Backend (C++ REST API)

`backend_cpp/chariva_api.cpp` is a lightweight C++ REST API (cpp-httplib style) exposing:
- `GET /api/characters`
- `GET /api/characters/:id`
- `GET /api/stories?character_id=`
- `GET/POST/DELETE /api/favorites`
- `GET/POST/DELETE /api/bookmarks`
- `GET/POST /api/quizzes`
- `POST /api/quiz-scores`
- `GET /api/health`

The mobile app works offline using SQLite; this API mirrors the same resources for sync/server use.
Build: see `backend_cpp/README.md`.
