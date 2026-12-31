import "db_service_stub.dart"
    if (dart.library.io) "db_service_io.dart"
    if (dart.library.html) "db_service_web.dart" as platform;

class DbService {
  static Future<void> init() => platform.DbService.init();
  static Future<List<String>> favIds() => platform.DbService.favIds();
  static Future<void> toggleFav(String id) => platform.DbService.toggleFav(id);
  static Future<bool> isFav(String id) => platform.DbService.isFav(id);
  static Future<List<String>> bookmarkIds() => platform.DbService.bookmarkIds();
  static Future<void> toggleBookmark(String id) => platform.DbService.toggleBookmark(id);
  static Future<bool> isBookmarked(String id) => platform.DbService.isBookmarked(id);
  static Future<void> setPref(String key, String value) => platform.DbService.setPref(key, value);
  static Future<String?> getPref(String key) => platform.DbService.getPref(key);
  static Future<void> addRecent(String id) => platform.DbService.addRecent(id);
  static Future<List<String>> recentIds() => platform.DbService.recentIds();
  static Future<void> saveScore(String quiz, int score, int total) => platform.DbService.saveScore(quiz, score, total);
  static Future<List<Map<String, Object?>>> scores() => platform.DbService.scores();
}

