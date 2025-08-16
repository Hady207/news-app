import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/resources/data_state.dart';
import 'package:news_app/features/daily_news/domain/usecases/get_article.dart';
import 'package:news_app/features/daily_news/presentation/bloc/remote_article_event.dart';
import 'package:news_app/features/daily_news/presentation/bloc/remote_article_state.dart';

class RemoteArticleBloc extends Cubit<RemoteArticleState> {
  final GetArticleUseCase _getArticleUseCase;

  RemoteArticleBloc(this._getArticleUseCase)
      : super(const RemoteArticleState.initial());

  void onGetArticles(
      GetArticles event, Emitter<RemoteArticleState> emit) async {
    final result = await _getArticleUseCase();

    emit(result.fold(
        right: (err) => RemoteArticleState.error(err),
        left: (data) => RemoteArticleState.success(data)));
  }
}
