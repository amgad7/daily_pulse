import 'package:cached_network_image/cached_network_image.dart';
import 'package:daily_pulse/core/routing/app_routes.dart';
import 'package:daily_pulse/core/widgets/spacing_widget.dart';
import 'package:daily_pulse/features/home_screen/models/TopHeadlinesModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/styles/app_text_style.dart';

class ArticleCardWidget extends StatelessWidget {
  final Article article;
  const ArticleCardWidget({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        GoRouter.of(
          context,
        ).pushNamed(AppRoutes.articleDetailsScreen, extra: article);
      },
      child: Padding(
        padding: EdgeInsets.only(bottom: 24.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 240.w,
                  child: Text(
                    article.title ?? "",
                    style: AppTextStyle.inter18SemiBold,
                    maxLines: 2,
                  ),
                ),
                HeightSpace(4),
                SizedBox(
                  width: 238,
                  child: Text(
                    "${article.author} . ${article.publishedAt}",
                    style: AppTextStyle.inter14Regular,
                  ),
                ),
              ],
            ),
            SizedBox(
              width: 112.w,
              height: 80.h,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CachedNetworkImage(
                  imageUrl:
                      article.urlToImage ??
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzesEme2q506k4ewF1ZR_upMlvC4RIJD2eXQ&s",
                  height: 206.h,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
