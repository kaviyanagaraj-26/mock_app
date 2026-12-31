import "package:sqflite/sqflite.dart";
import "package:path/path.dart";
import "../data/character_data.dart";

class DbService {
  static Database? _db;
  static Future<void> init() async { await db; }
  static Future<Database> get db async {
    if (_db != null) return _db!;
    final path = join(await getDatabasesPath(), "chariva.db");
    _db = await openDatabase(path, version: 2,
      onCreate: (d, v) async { await _create(d); },
      onUpgrade: (d, oldV, newV) async {
        if (oldV < 2) {
          await d.execute("DROP TABLE IF EXISTS characters");
          await d.execute("DROP TABLE IF EXISTS stories");
          await _create(d);
        }
      },
    );
    return _db!;
  }

  static Future<void> _create(Database d) async {
    await d.execute("CREATE TABLE IF NOT EXISTS characters(id TEXT PRIMARY KEY,name TEXT,origin TEXT,era TEXT,category TEXT,tagline TEXT,description TEXT,background TEXT,culturalSignificance TEXT,facts TEXT,traits TEXT,imageEmoji TEXT)");
    await d.execute("CREATE TABLE IF NOT EXISTS stories(id INTEGER PRIMARY KEY AUTOINCREMENT,character_id TEXT,title TEXT)");
    await d.execute("CREATE TABLE IF NOT EXISTS favorites(id TEXT PRIMARY KEY)");
    await d.execute("CREATE TABLE IF NOT EXISTS bookmarks(id TEXT PRIMARY KEY)");
    await d.execute("CREATE TABLE IF NOT EXISTS preferences(key TEXT PRIMARY KEY,value TEXT)");
    await d.execute("CREATE TABLE IF NOT EXISTS quiz_scores(id INTEGER PRIMARY KEY AUTOINCREMENT,quiz TEXT,score INTEGER,total INTEGER,created_at TEXT)");
    final existing = await d.query("characters");
    if (existing.isEmpty) {
      for (final c in CharacterData.all) {
        await d.insert("characters", {"id":c.id,"name":c.name,"origin":c.origin,"era":c.era,"category":c.category,"tagline":c.tagline,"description":c.description,"background":c.background,"culturalSignificance":c.culturalSignificance,"facts":c.facts.join("|"),"traits":c.traits,"imageEmoji":c.imageEmoji});
        for (final s in c.stories) { await d.insert("stories", {"character_id":c.id,"title":s}); }
      }
    }
    await d.insert("preferences", {"key":"guest_mode","value":"true"}, conflictAlgorithm: ConflictAlgorithm.ignore);
    await d.insert("preferences", {"key":"onboarded","value":"false"}, conflictAlgorithm: ConflictAlgorithm.ignore);
    await d.insert("preferences", {"key":"recent","value":""}, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  static Future<List<String>> favIds() async => (await (await db).query("favorites")).map((e) => e["id"] as String).toList();
  static Future<void> toggleFav(String id) async { final d = await db; final r = await d.query("favorites", where:"id=?", whereArgs:[id]); if (r.isEmpty) { await d.insert("favorites", {"id":id}); } else { await d.delete("favorites", where:"id=?", whereArgs:[id]); } }
  static Future<bool> isFav(String id) async => (await (await db).query("favorites", where:"id=?", whereArgs:[id])).isNotEmpty;

  static Future<List<String>> bookmarkIds() async => (await (await db).query("bookmarks")).map((e) => e["id"] as String).toList();
  static Future<void> toggleBookmark(String id) async { final d = await db; final r = await d.query("bookmarks", where:"id=?", whereArgs:[id]); if (r.isEmpty) { await d.insert("bookmarks", {"id":id}); } else { await d.delete("bookmarks", where:"id=?", whereArgs:[id]); } }
  static Future<bool> isBookmarked(String id) async => (await (await db).query("bookmarks", where:"id=?", whereArgs:[id])).isNotEmpty;

  static Future<void> setPref(String key, String value) async => (await db).insert("preferences", {"key":key,"value":value}, conflictAlgorithm: ConflictAlgorithm.replace);
  static Future<String?> getPref(String key) async { final r = await (await db).query("preferences", where:"key=?", whereArgs:[key]); return r.isEmpty ? null : r.first["value"] as String?; }

  static Future<void> addRecent(String id) async {
    final cur = (await getPref("recent")) ?? "";
    final list = cur.split(",").where((e) => e.isNotEmpty && e != id).toList();
    list.insert(0, id);
    await setPref("recent", list.take(6).join(","));
  }
  static Future<List<String>> recentIds() async {
    final cur = (await getPref("recent")) ?? "";
    return cur.split(",").where((e) => e.isNotEmpty).toList();
  }

  static Future<void> saveScore(String quiz, int score, int total) async {
    await (await db).insert("quiz_scores", {"quiz":quiz,"score":score,"total":total,"created_at":DateTime.now().toIso8601String()});
  }
  static Future<List<Map<String,Object?>>> scores() async => (await db).query("quiz_scores", orderBy: "id DESC");
}

