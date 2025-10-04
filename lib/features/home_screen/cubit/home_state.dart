import 'package:daily_pulse/features/home_screen/models/TopHeadlinesModel.dart';

abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class LoadingTopHeadlinesState extends HomeStates {}

class SuccessTopHeadlinesState extends HomeStates {
  final ArticlesModel topHeadlines;
  SuccessTopHeadlinesState(this.topHeadlines);
}

class HomeErrorState extends HomeStates {
  final String error;
  HomeErrorState(this.error);
}
