import "db_service.dart";

class FavoritesService {
  static Future<List<String>> load() => DbService.favIds();
  static Future<void> toggle(String id) => DbService.toggleFav(id);
  static Future<bool> isFav(String id) => DbService.isFav(id);
}
