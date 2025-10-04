import 'dart:developer';

import '../../../core/constant/app_constant.dart';
import '../../../core/networking/api_endpoints.dart';
import '../../../core/networking/dio_helper.dart';
import '../../home_screen/models/TopHeadlinesModel.dart';

class SearchResultServices {
  static searchItemByName(String query) async {
    try {
      final response = await DioHelper.getRequest(
        endpoint: ApiEndpoints.searchEndpoint,
        query: {"apiKey": AppConstants.newsApiKey, "q": query},
      );
      if (response.statusCode == 200) {
        ArticlesModel topHeadlinesModel = ArticlesModel.fromJson(
          response.data,
        );
        return topHeadlinesModel;
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}
