import 'package:dio/dio.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/home/models/top_headlines_body_model.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';

class HomeService {
  final Dio aDio = Dio();
  Future<TopHeadlinesResponseModel> getTopHeadlines(
    TopHeadlinesBodyModel body,
  ) async {
    aDio.options.baseUrl = AppConstants.baseUrl;
    try {
      final headers = {'Authorization': 'Bearer ${AppConstants.apiKey}'};
      final response = await aDio.get(
        AppConstants.topHeadlines,
        queryParameters: body.toMap(),
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return TopHeadlinesResponseModel.fromMap(response.data);
      } else {
        throw Exception(response.statusMessage);
      }
    } catch (e) {
      rethrow;
    }
  }
}
