


import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_4/models/category_model.dart';
import 'package:flutter_application_4/screens/home_screen/widgets/news_listview.dart';
import 'package:flutter_application_4/services/news_services.dart';
class CategoryCard extends StatefulWidget {
  const CategoryCard( {super.key, required this.cat });
  final CategoryModel cat ; 

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  @override

Widget build(BuildContext context) {

return GestureDetector(
  onTap: () {
    // setState(() {
    NewsListview(catName: widget.cat.categoryName,);
    // });
  },

  child: Container(
    margin: const EdgeInsets.symmetric(horizontal: 5),
          width: 150, 
          height: 80,
          decoration: BoxDecoration(
            image: DecorationImage( image: NetworkImage(
              widget.cat.imageUrl ),
              fit:BoxFit.cover
              ),
              borderRadius: BorderRadius.circular(15),
  
          ),
          child:  
          Center(child: Text("${widget.cat.categoryName}",style: TextStyle(fontSize: 20 , color: Colors.white , fontWeight:FontWeight.bold), )),
        ),
);
}
}