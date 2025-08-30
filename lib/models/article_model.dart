class ArticleModel {
  final String? image;
  final String title;
  final String? subTitle;
  final String url;

 const ArticleModel({
  required  this.url, 
    required this.image,
    required this.subTitle,
    required this.title,
  });

  factory ArticleModel.fromJsonData(json) {
    return ArticleModel(
      image: json['urlToImage'],
      subTitle: json['description'],
      title: json['title'],
      url: json['url']
    );
  }
}
