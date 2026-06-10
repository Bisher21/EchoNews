import 'package:news_app/core/services/hive_storage.dart';
import '../../../core/models/article_model.dart';
import '../../../core/utils/app_constants.dart';

class FavoriteServices {
  final _storageHiveServices = HiveStorage();

  Future<List<Article>> getFavorites() async {
    final initialFavArticles = await _storageHiveServices.getData<List<dynamic>?>(AppConstants.favKey);
    if (initialFavArticles == null) return [];
    return initialFavArticles.map((e)=> e as Article).toList();
  }

  Future<void> removeFavorite(Article article) async {
    // 1. Fetch all current favorites
    final initialFavArticles = await getFavorites();
    
    // 2. Remove the specific article by comparing its unique URL
    initialFavArticles.removeWhere((element) => element.url == article.url);
    
    // 3. Save the updated list back to Hive
    await _storageHiveServices.saveData(AppConstants.favKey, initialFavArticles);
  }
}
