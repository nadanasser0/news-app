import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_4/models/article_model.dart';
import 'package:flutter_application_4/screens/home_screen/widgets/news_tiles.dart';
import 'package:flutter_application_4/services/news_services.dart';

class NewsListview extends StatefulWidget {
  NewsListview({String this.catName="",super.key});
  String catName;

  @override
  State<NewsListview> createState() => _NewsListviewState();
}

class _NewsListviewState extends State<NewsListview> {
  List<ArticleModel> articles = [];
  bool isLoading = true;
  // final String catName =""; 

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
     articles = await NewsServices(dio: Dio()).getNews(catName: widget.catName );
     isLoading = false ;
     setState(() {});
     
  }

  @override
  Widget build(BuildContext context) {
    return 
    isLoading ? Center(child: CircularProgressIndicator()):
    Expanded(
      child: ListView.builder(
        itemBuilder: (context, index) =>
            NewsTiles(articleModel: articles[index]),

        scrollDirection: Axis.vertical,
        itemCount: articles.length,
      ),
    );
  }
}
