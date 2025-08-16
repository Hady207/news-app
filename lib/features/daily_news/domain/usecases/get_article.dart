import 'package:news_app/core/resources/data_state.dart';
import 'package:news_app/core/usecases/usecase.dart';
import 'package:news_app/features/daily_news/domain/entity/article.dart';
import 'package:news_app/features/daily_news/data/repository/article_repository.dart';

class GetArticleUseCase
    implements UseCase<List<ArticleEntity>, void> {

  final ArticleRepository _articleRepository;

  GetArticleUseCase(this._articleRepository);

  @override
  Future<Either<List<ArticleEntity>, Error>> call({void params}) {
    return _articleRepository.getNewsArticles();
  }
}
