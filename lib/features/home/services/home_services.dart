import 'package:dio/dio.dart';

import '../../../core/utils/app_constants.dart';
import '../models/top_headlines_body.dart';
import '../../../core/models/news_response.dart';

class HomeServices {
  final aDio = Dio();
  Future<NewsResponse> getTopHeadLines(TopHeadlinesBody body) async {
    try {
      aDio.options.baseUrl = AppConstants.baseUrl;
      final headers = {'Authorization': 'Bearer ${AppConstants.apiKey}'};
      final response = await aDio.get(
        AppConstants.topHeadLines,
        queryParameters: body.toMap(),
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return NewsResponse.fromMap(response.data);
      } else {
        throw Exception(response.statusMessage);
      }
    } catch (e) {
      rethrow;
    }
  }
}
