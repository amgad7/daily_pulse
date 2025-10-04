import 'package:daily_pulse/features/home_screen/cubit/home_state.dart';
import 'package:daily_pulse/features/home_screen/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());

  final HomeRepo homeRepo = HomeRepo();
  getTopHeadlines() async {
    emit(LoadingTopHeadlinesState());
    try {
      final response = await HomeRepo.getTopHeadlineArticle();
      emit(SuccessTopHeadlinesState(response));
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}
