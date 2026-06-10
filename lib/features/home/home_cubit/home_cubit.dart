import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/services/hive_storage.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/home/models/top_headlines_body.dart';
import 'package:news_app/features/home/services/home_services.dart';

import '../../../core/models/article_model.dart';


part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  final HomeServices _homeServices = HomeServices();
  //final StorageServices _storage = StorageServices();
  final HiveStorage _storageHiveService = HiveStorage();
  Future<void> getTopHeadlines() async {
    emit(TopHeadlineLoading());
    try {
      TopHeadlinesBody body = TopHeadlinesBody(
        category: 'business',
        country: 'us',
        page: 1,
        pageSize: 8,
      );
      final result = await _homeServices.getTopHeadLines(body);

      emit(TopHeadlineLoaded(result.articles));
    } catch (e) {
      emit(TopHeadlineError(e.toString()));
    }
  }

  Future<void> getRecommendedNews() async {
    emit(RecommendedNewsLoading());
    try {
      TopHeadlinesBody body = TopHeadlinesBody(
        country: 'us',
        page: 1,
        pageSize: 20,
      );
      final result = await _homeServices.getTopHeadLines(body);
      final articles = result.articles;
      final favArticles = await _getFavorites();
      for (int i = 0; i < articles!.length; i++) {
        var article = articles[i];
        final isFound = favArticles.any(
          (element) => element.title == article.title,
        );
        if (isFound) {
          article = article.copyWith(isFavorite: true);
          articles[i] = article;
        }
      }
      emit(RecommendedNewsLoaded(articles));
    } catch (e) {
      emit(RecommendedNewsError(e.toString()));
    }
  }

  Future<void> setFavorite(Article article) async {
    emit(FavoriteLoading(article.title ?? ''));
    try {
      final favArticles = await _getFavorites();
      final isFound = favArticles.any(
        (element) => element.title == article.title,
      );

      if (isFound) {
        final index = favArticles.indexWhere(
          (element) => element.title == article.title,
        );
        favArticles.remove(favArticles[index]);
        // await _storage.setStringList(
        //   AppConstants.favKey,
        //   favArticles.map((e) => e.toJson()).toList(),
        // );
        await _storageHiveService.saveData<List<Article>>(
          AppConstants.favKey,
          favArticles,
        );
        emit(FavoriteRemoved(article.title ?? ''));
      } else {
        favArticles.add(article);
        // await _storage.setStringList(
        //   AppConstants.favKey,
        //   favArticles.map((e) => e.toJson()).toList(),
        // );
        await _storageHiveService.saveData<List<Article>>(
          AppConstants.favKey,
          favArticles,
        );
        emit(FavoriteAdded(article.title ?? ''));
      }
    } catch (e) {
      emit(FavoriteError(e.toString(), article.title ?? ''));
    }
  }

  Future<List<Article>> _getFavorites() async {
    //final favorites = await _storage.getStringList(AppConstants.favKey);
    final favorites = await _storageHiveService.getData<List<dynamic>?>(
      AppConstants.favKey,
    );
    if(favorites==null) return [];
    // final List<Article> favArticles = [];
    //
    // if (favorites != null) {
    //   for (var favArticleString in favorites) {
    //     final favArticle = Article.fromJson(favArticleString);
    //     favArticles.add(favArticle);
    //   }
    // }
    return favorites.map((e)=> e as Article).toList();
  }
}
