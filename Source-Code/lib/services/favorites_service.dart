import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const _key = 'favorite_ids';
  static Future<List<String>> load() async {
    final p = await SharedPreferences.getInstance();
    return p.getStringList(_key) ?? <String>[];
  }
  static Future<void> toggle(String id) async {
    final p = await SharedPreferences.getInstance();
    final list = p.getStringList(_key) ?? <String>[];
    if (list.contains(id)) { list.remove(id); } else { list.add(id); }
    await p.setStringList(_key, list);
  }
  static Future<bool> isFav(String id) async => (await load()).contains(id);
}
