import 'package:daily_pulse/core/routing/app_routes.dart';
import 'package:daily_pulse/core/styles/app_text_style.dart';
import 'package:daily_pulse/features/home_screen/cubit/home_cubit.dart';
import 'package:daily_pulse/features/home_screen/models/TopHeadlinesModel.dart';
import 'package:daily_pulse/features/home_screen/widgets/article_card_widget.dart';
import 'package:daily_pulse/features/home_screen/widgets/custom_category_item_widget.dart';
import 'package:daily_pulse/features/home_screen/widgets/search_text_field_widget.dart';
import 'package:daily_pulse/features/home_screen/widgets/top_headline_item_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/spacing_widget.dart';
import 'cubit/home_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    BlocProvider.of<HomeCubit>(context).getTopHeadlines();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Color(0xffE9EEFA),
        toolbarHeight: 100.h,
        title: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text("explore".tr(), style: AppTextStyle.appBarTextStyle),
        ),
        actions: [
          SearchTextFieldWidget(),
          IconButton(
            onPressed: () {
              context.locale =
                  context.locale == Locale('en') ? Locale('ar') : Locale('en');
            },
            icon: Icon(Icons.language),
          ),
        ],
      ),

      body: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          if (state is LoadingTopHeadlinesState) {
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }
          if (state is HomeErrorState) {
            return Center(child: Text(state.error));
          }
          if (state is SuccessTopHeadlinesState) {
            ArticlesModel topHeadlinesModel = state.topHeadlines;
            return Column(
              children: [
                HeightSpace(16),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 32.w),
                  child: SizedBox(
                    height: 40.h,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      children: [
                        CustomCategoryItemWidget(
                          title: "travel".tr(),
                          onTap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultScreen,
                              extra: "travel".tr(),
                            );
                          },
                        ),
                        CustomCategoryItemWidget(
                          title: "technology".tr(),
                          onTap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultScreen,
                              extra: "technology".tr(),
                            );
                          },
                        ),
                        CustomCategoryItemWidget(
                          title: "business".tr(),
                          onTap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultScreen,
                              extra: "business".tr(),
                            );
                          },
                        ),
                        CustomCategoryItemWidget(
                          title: "entertainment".tr(),
                          onTap: () {
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultScreen,
                              extra: "entertainment".tr(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                HeightSpace(24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    children: [
                      TopHeadlineItemWidget(
                        title: topHeadlinesModel.articles![0].title ?? "",
                        imageUrl: topHeadlinesModel.articles![0].urlToImage,
                        date: DateFormat(
                          'yyyy-MM-dd  kk:mm',
                        ).format(topHeadlinesModel.articles![0].publishedAt!),
                        authorName: topHeadlinesModel.articles![0].author ?? "",
                      ),
                    ],
                  ),
                ),
                HeightSpace(24),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: ListView.builder(
                      itemCount: topHeadlinesModel.articles!.length,

                      itemBuilder: (context, index) {
                        Article article = topHeadlinesModel.articles![index];
                        return ArticleCardWidget(article: article);
                      },
                    ),
                  ),
                ),
              ],
            );
          }
          return Container();
        },
      ),
    );
  }
}
