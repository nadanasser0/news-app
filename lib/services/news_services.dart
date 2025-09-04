import 'package:dio/dio.dart';
import 'package:flutter_application_4/models/article_model.dart';

class NewsServices {
  final Dio dio;
  NewsServices({required this.dio});

  Future<List<ArticleModel>> getNews({catName = ""}) async {
    // try {

    var response;

    if (catName.isNotEmpty) {
      response = await dio.get(
        "https://newsapi.org/v2/top-headlines?category=${catName}&country=us&apiKey=614a44b3b48e4184b71dd49e9f7e3996",
      );
    } else {
      response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&apiKey=614a44b3b48e4184b71dd49e9f7e3996",
      );
    }



    print(response);
    Map<String, dynamic> jsonData = response.data;

    List<dynamic> articles = jsonData["articles"];
    List<ArticleModel> articlesList = [];
    ArticleModel articleModel;

    for (var article in articles) {
      articleModel = ArticleModel(
        imageUrl: article["urlToImage"],
        title: article["title"],
        subTitle: article["description"],
      );
      articlesList.add(articleModel);
    }

    return articlesList;
    // }
    // on Exception catch (e) {
    //   return [];
    // }
  }
}
