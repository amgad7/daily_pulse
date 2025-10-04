import 'package:cached_network_image/cached_network_image.dart';
import 'package:daily_pulse/core/styles/app_text_style.dart';
import 'package:daily_pulse/core/widgets/spacing_widget.dart';
import 'package:daily_pulse/features/home_screen/models/TopHeadlinesModel.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final Article article;
  const ArticleDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.green,
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: 316.h,
              child: CachedNetworkImage(
                imageUrl:
                    article.urlToImage ??
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzesEme2q506k4ewF1ZR_upMlvC4RIJD2eXQ&s",
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              top: 300.h,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                padding: EdgeInsets.only(top: 24.h, left: 32.w, right: 32.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(32.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title ?? "",
                        style: AppTextStyle.inter18SemiBold,
                      ),
                      HeightSpace(16),
                      Text(
                        "${article.author} . ${DateFormat( 'yyyy-MM-dd  kk:mm').format(article.publishedAt!)}",
                        style: AppTextStyle.inter14Regular,
                      ),
                      HeightSpace(24),
                      Text(
                        article.description ?? "",
                        style: AppTextStyle.inter16Medium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
