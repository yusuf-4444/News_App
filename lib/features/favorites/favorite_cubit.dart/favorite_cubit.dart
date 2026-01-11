import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/services/favorite_manager.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  Future<void> getAllFavorites() async {
    try {
      emit(FavoriteLoading());
      final favorites = FavoriteManager.getAllFavorites();
      if (favorites.isEmpty) {
        emit(FavoriteEmpty());
      } else {
        emit(FavoriteSuccess(favorites));
      }
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  void toggleFavorite(Articles article) async {
    try {
      emit(FavoriteLoading());
      final articleUrl = article.url ?? '';

      final isFavorite = FavoriteManager.isFavorite(articleUrl);
      if (isFavorite) {
        await FavoriteManager.removeFromFavorites(articleUrl);
      } else {
        await FavoriteManager.addToFavorites(article);
      }
      final favorites = FavoriteManager.getAllFavorites();
      emit(FavoriteSuccess(favorites));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  bool isFavorite(String articleUrl) {
    return FavoriteManager.isFavorite(articleUrl);
  }
}
