import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsServices {
  final Dio dio;

const  NewsServices(this.dio);

  Future<List<ArticleModel>> getNewsMethod({required String category}) async {
    try {
      Response response = await dio.get(
        'https://newsapi.org/v2/top-headlines?apiKey=a2621a9a7c5f4716ace131d0a9efbfa1&country=us&category=$category',
      );
      Map<String, dynamic> jasonData = response.data;
      List<dynamic> articles = jasonData['articles'];

      List<ArticleModel> articleList = [];

      for (var article in articles) {
        ArticleModel articleModel = ArticleModel.fromJsonData(article);
        articleList.add(articleModel);
      }
      return articleList;
    } catch (e) {
      return [];
    }
  }
}
