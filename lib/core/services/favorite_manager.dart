import 'package:hive/hive.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';

class FavoriteManager {
  static const String _boxName = 'favorites';

  static Box<Articles> get _box => Hive.box<Articles>(_boxName);

  static Future<void> addToFavorites(Articles article) async {
    await _box.put(article.url, article);
  }

  static Future<void> removeFromFavorites(String url) async {
    await _box.delete(url);
  }

  static bool isFavorite(String url) {
    return _box.containsKey(url);
  }

  static List<Articles> getAllFavorites() {
    return _box.values.toList();
  }

  static Future<void> clearFavorites() async {
    await _box.clear();
  }
}
