import "dart:convert";
import "package:shared_preferences/shared_preferences.dart";
import "../data/character_data.dart";

class DbService {
  static SharedPreferences? _p;
  static Future<void> init() async { await _prefs; }
  static Future<SharedPreferences> get _prefs async => _p ??= await SharedPreferences.getInstance();
  static Future<List<String>> _list(String key) async {
    final raw = (await _prefs).getString(key) ?? "[]";
    return (json.decode(raw) as List<dynamic>).cast<String>();
  }
  static Future<void> _setList(String key, List<String> v) async => (await _prefs).setString(key, json.encode(v));

  static Future<List<String>> favIds() => _list("favorites");
  static Future<void> toggleFav(String id) async {
    final l = await favIds();
    if (l.contains(id)) { l.remove(id); } else { l.add(id); }
    await _setList("favorites", l);
  }
  static Future<bool> isFav(String id) async => (await favIds()).contains(id);

  static Future<List<String>> bookmarkIds() => _list("bookmarks");
  static Future<void> toggleBookmark(String id) async {
    final l = await bookmarkIds();
    if (l.contains(id)) { l.remove(id); } else { l.add(id); }
    await _setList("bookmarks", l);
  }
  static Future<bool> isBookmarked(String id) async => (await bookmarkIds()).contains(id);

  static Future<void> setPref(String key, String value) async => (await _prefs).setString("pref_", value);
  static Future<String?> getPref(String key) async => (await _prefs).getString("pref_");

  static Future<void> addRecent(String id) async {
    final l = (await getPref("recent") ?? "").split(",").where((e) => e.isNotEmpty && e != id).toList();
    l.insert(0, id);
    await setPref("recent", l.take(6).join(","));
  }
  static Future<List<String>> recentIds() async => (await getPref("recent") ?? "").split(",").where((e) => e.isNotEmpty).toList();

  static Future<void> saveScore(String quiz, int score, int total) async {
    final l = await _list("quiz_scores");
    l.add(json.encode({"quiz": quiz, "score": score, "total": total, "created_at": DateTime.now().toIso8601String()}));
    await _setList("quiz_scores", l);
  }
  static Future<List<Map<String, Object?>>> scores() async =>
      (await _list("quiz_scores")).map((s) => json.decode(s) as Map<String, Object?>).toList().reversed.toList();

  static List<dynamic> get characters => CharacterData.all;
}

