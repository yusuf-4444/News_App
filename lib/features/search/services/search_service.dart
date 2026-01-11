import 'package:dio/dio.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';
import 'package:news_app/features/search/models/every_thing_body_model.dart';

class SearchService {
  final aDio = Dio();

  Future<TopHeadlinesResponseModel> search(EveryThingBodyModel body) async {
    aDio.options.baseUrl = AppConstants.baseUrl;
    final headers = {'Authorization': 'Bearer ${AppConstants.apiKey}'};
    try {
      final response = await aDio.get(
        AppConstants.everything,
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
