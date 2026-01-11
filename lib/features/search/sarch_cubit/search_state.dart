part of 'search_cubit.dart';

class SearchState {}

final class SearchInitial extends SearchState {}

final class SearchLoading extends SearchState {}

final class SearchSuccess extends SearchState {
  SearchSuccess(this.articles);
  final List<Articles> articles;
}

final class SearchError extends SearchState {
  SearchError(this.message);
  final String message;
}
