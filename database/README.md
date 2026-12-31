# Database (SQLite)

App uses on-device SQLite via `sqflite` for:
- characters (seeded)
- stories
- favorites
- bookmarks
- preferences (guest mode, onboarding)
- quiz_scores

DB file: `chariva.db`
Schema is created/migrated in `Source-Code/lib/services/db_service.dart`.
