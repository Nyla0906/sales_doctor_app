import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_doctor/features/news/data/model/news_model.dart';
import 'package:sales_doctor/features/news/data/repo/news_repo.dart';

class NewsState {
  final bool loading;
  final List<NewsModel> data;
  final String? error;

  NewsState({required this.loading, required this.data, this.error});

  NewsState copyWith({bool? loading, List<NewsModel>? data, String? error}) {
    return NewsState(
      loading: loading ?? this.loading,
      data: data ?? this.data,
      error: error ?? this.error,
    );
  }
}

class NewsCubit extends Cubit<NewsState> {
  final NewsRepo repo;

  NewsCubit(this.repo) : super(NewsState(loading: false, data: []));

  Future<void> fetchNews() async {
    emit(state.copyWith(loading: true));
    try {
      final res = await repo.getNews();
      emit(state.copyWith(loading: false, data: res));
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }
}