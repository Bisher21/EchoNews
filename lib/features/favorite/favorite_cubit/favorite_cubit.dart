import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/news_response.dart';
import 'package:news_app/features/favorite/services/favorite_services.dart';

import '../../../core/models/article_model.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  final favoriteServices = FavoriteServices();

  /// True if at least one item was removed during this cubit's lifetime.
  bool didRemoveAny = false;

  Future<void> getFavoriteItems() async {
    emit(FavoriteLoading());
    try {
      final result = await favoriteServices.getFavorites();
      emit(FavoriteLoaded(result));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> removeFavorite(Article article) async {
    emit(RemovingFavoriteItem());
    try {
      await favoriteServices.removeFavorite(article);
      didRemoveAny = true;
      emit(const FavoriteItemRemoved());
      getFavoriteItems(); // Refresh the list
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }
}