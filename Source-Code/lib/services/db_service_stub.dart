class DbService {
  static Future<void> init() => throw _unsupported();
  static Never _unsupported() => throw UnsupportedError("DbService requires dart:io or dart:html");
  static Future<List<String>> favIds() => throw _unsupported();
  static Future<void> toggleFav(String id) => throw _unsupported();
  static Future<bool> isFav(String id) => throw _unsupported();
  static Future<List<String>> bookmarkIds() => throw _unsupported();
  static Future<void> toggleBookmark(String id) => throw _unsupported();
  static Future<bool> isBookmarked(String id) => throw _unsupported();
  static Future<void> setPref(String key, String value) => throw _unsupported();
  static Future<String?> getPref(String key) => throw _unsupported();
  static Future<void> addRecent(String id) => throw _unsupported();
  static Future<List<String>> recentIds() => throw _unsupported();
  static Future<void> saveScore(String quiz, int score, int total) => throw _unsupported();
  static Future<List<Map<String, Object?>>> scores() => throw _unsupported();
}

