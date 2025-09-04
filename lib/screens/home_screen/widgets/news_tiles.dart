import 'package:flutter/material.dart';
import 'package:flutter_application_4/models/article_model.dart';

class NewsTiles extends StatelessWidget {
  const NewsTiles({super.key , required this.articleModel});
 final ArticleModel articleModel ; 

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              articleModel.imageUrl ??"",
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
          ),
      
          SizedBox(height: 12),
          Text(
            articleModel.title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
      
          SizedBox(height: 4),
          
          Text(
           articleModel.subTitle,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
