import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/models/top_headlines_body_model.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';
import 'package:news_app/features/home/services/home_service.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final HomeService _homeService = HomeService();

  Future<void> fetchTopHeadlines() async {
    emit(TopHeadlinesLoading());
    try {
      const body = TopHeadlinesBodyModel(
        category: 'business',
        pageSize: 10,
        page: 1,
      );
      final response = await _homeService.getTopHeadlines(body);
      emit(TopHeadlinesSuccess(response.articles!));
    } catch (e) {
      emit(TopHeadlinesError(e.toString()));
    }
  }

  Future<void> fetchRecommendations() async {
    emit(RecommendationsLoading());
    try {
      const body = TopHeadlinesBodyModel(pageSize: 15, page: 1);
      final response = await _homeService.getTopHeadlines(body);
      emit(RecommendationsSuccess(response.articles!));
    } catch (e) {
      emit(RecommendationsError(e.toString()));
    }
  }
}
