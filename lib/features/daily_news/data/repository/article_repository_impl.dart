import 'dart:io';

import 'package:dio/dio.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/resources/data_state.dart';
import 'package:news_app/features/daily_news/data/data_sources/remote/news_api_service.dart';
import 'package:news_app/features/daily_news/data/models/article.dart';
import 'package:news_app/features/daily_news/domain/entity/article.dart';
import 'package:news_app/features/daily_news/data/repository/article_repository.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  final NewsApiService _newsApiService;

  ArticleRepositoryImpl(this._newsApiService);

  @override
  Future<Either<DataState<List<ArticleEntity>>, Error>>
      getNewsArticles() async {
    try {
      final List<ArticleModel> responseDto =
          await _newsApiService.getNewsArticles(
              apiKey: newsAPIKey,
              country: countryQuery,
              category: categoryQuery);
      return left(responseDto.map((e) => ArticleEntity()));
    } on DioException catch (e) {
      return right(e);
    }
  }
}
