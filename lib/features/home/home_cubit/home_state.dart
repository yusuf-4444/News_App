part of 'home_cubit.dart';

class HomeState {}

final class HomeInitial extends HomeState {}

final class TopHeadlinesLoading extends HomeState {}

final class TopHeadlinesSuccess extends HomeState {
  TopHeadlinesSuccess(this.articles);
  final List<Articles> articles;
}

final class TopHeadlinesError extends HomeState {
  TopHeadlinesError(this.errorMessage);
  final String errorMessage;
}

final class RecommendationsLoading extends HomeState {}

final class RecommendationsSuccess extends HomeState {
  RecommendationsSuccess(this.articles);
  final List<Articles> articles;
}

final class RecommendationsError extends HomeState {
  RecommendationsError(this.errorMessage);
  final String errorMessage;
}
