import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/widgets/news_tile.dart';

class NewsListVeiw extends StatelessWidget {
  const NewsListVeiw({super.key, required this.articlesModel});

final  List<ArticleModel> articlesModel;

  // indicator
  @override
  Widget build(BuildContext context) {
    return  SliverList(
          delegate: SliverChildBuilderDelegate(
            childCount: articlesModel.length,
            (context, index) => NewsTile(article: articlesModel[index]),
          ),
        );
  }
}
