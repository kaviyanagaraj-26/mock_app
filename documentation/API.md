# API Endpoints (C++ REST Backend)

Base URL: https://<your-host>:8080 (configure via --dart-define=API_BASE=...)

- GET /api/health - health check
- GET /api/characters - list characters
- GET /api/characters/:id - character detail
- GET /api/stories?character_id= - stories
- GET /api/favorites - list favorites
- POST /api/favorites - add favorite {id}
- DELETE /api/favorites/:id - remove favorite
- GET /api/bookmarks - list bookmarks
- POST /api/bookmarks - add bookmark {id}
- DELETE /api/bookmarks/:id - remove bookmark
- GET /api/quizzes - list quizzes
- POST /api/quizzes - create quiz
- POST /api/quiz-scores - save score
- GET /api/quiz-scores - list scores
