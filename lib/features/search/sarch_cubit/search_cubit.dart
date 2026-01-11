import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';
import 'package:news_app/features/search/models/every_thing_body_model.dart';
import 'package:news_app/features/search/services/search_service.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());
  final SearchService _searchService = SearchService();
  Future<void> search(String query) async {
    emit(SearchLoading());
    try {
      final response = await _searchService.search(
        EveryThingBodyModel(q: query),
      );
      emit(SearchSuccess(response.articles!));
    } catch (e) {
      emit(SearchError(e.toString()));
    }
  }
}
