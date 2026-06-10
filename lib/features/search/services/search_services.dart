import 'package:dio/dio.dart';
import 'package:news_app/core/models/news_response.dart';

import '../../../core/utils/app_constants.dart';
import '../models/search_body.dart';

class SearchServices {
  final aDio=Dio();

  Future<NewsResponse> search(SearchBody body) async{
try{
  aDio.options.baseUrl = AppConstants.baseUrl;
  final headers = {'Authorization': 'Bearer ${AppConstants.apiKey}'};
  final response = await aDio.get(
    AppConstants.everything,
    queryParameters: body.toMap(),
    options: Options(headers: headers),
  );
  if (response.statusCode == 200) {
    return NewsResponse.fromMap(response.data);
  } else {
    throw Exception(response.statusMessage);
  }
}catch(e){
  rethrow;
}
  }
}