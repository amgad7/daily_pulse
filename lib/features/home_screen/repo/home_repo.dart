import 'dart:developer';

import '../../../core/constant/app_constant.dart';
import '../../../core/networking/api_endpoints.dart';
import '../../../core/networking/dio_helper.dart';
import '../models/TopHeadlinesModel.dart';

class HomeRepo {
  static getTopHeadlineArticle() async {
    try {
      final response = await DioHelper.getRequest(
        endpoint: ApiEndpoints.topHeadlines,
        query: {"apiKey": AppConstants.newsApiKey, "country": "us"},
      );
      if (response.statusCode == 200) {
        ArticlesModel articleModel = ArticlesModel.fromJson(response.data);
        return articleModel;
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}
