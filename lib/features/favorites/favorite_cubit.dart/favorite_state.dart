part of 'favorite_cubit.dart';

class FavoriteState {}

final class FavoriteInitial extends FavoriteState {}

final class FavoriteSuccess extends FavoriteState {
  final List<Articles> articles;
  FavoriteSuccess(this.articles);
}

final class FavoriteError extends FavoriteState {
  final String message;
  FavoriteError(this.message);
}

final class FavoriteLoading extends FavoriteState {}

final class FavoriteEmpty extends FavoriteState {}
