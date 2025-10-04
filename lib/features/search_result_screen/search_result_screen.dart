import 'package:daily_pulse/core/styles/app_text_style.dart';
import 'package:daily_pulse/features/search_result_screen/services/search_result_services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/widgets/spacing_widget.dart';
import '../home_screen/models/TopHeadlinesModel.dart';
import '../home_screen/widgets/article_card_widget.dart';

class SearchResultScreen extends StatelessWidget {
  final String query;
  const SearchResultScreen({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("search_result".tr(), style: AppTextStyle.black14SemiBold),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: SearchResultServices.searchItemByName(query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          if (snapshot.hasData) {
            ArticlesModel topHeadlinesModel =
                snapshot.data as ArticlesModel;
            if (topHeadlinesModel.totalResults == 0) {
              return Center(child: Text("No Data"));
            }
            return Column(
              children: [
                HeightSpace(24),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: ListView.builder(
                      itemCount: topHeadlinesModel.articles!.length,

                      itemBuilder: (context, index) {
                        Article article = topHeadlinesModel.articles![index];
                        return ArticleCardWidget(
                          article: article
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          } else {
            return Center(child: Text("Something went wrong"));
          }
        },
      ),
    );
  }
}
