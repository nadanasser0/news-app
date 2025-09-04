import 'package:flutter/material.dart';
import 'package:flutter_application_4/models/category_model.dart';
import 'package:flutter_application_4/screens/home_screen/widgets/category_card.dart';

class CategoryListview extends StatelessWidget {
 CategoryListview({super.key});

final List<CategoryModel> categories = [
  CategoryModel(
    imageUrl: "https://media.istockphoto.com/id/1164736873/photo/silhouette-action-sport-outdoors-of-a-group-of-kids-having-fun-playing-soccer-football-for.jpg?s=612x612&w=0&k=20&c=nTeHF_1btt_PCZ6M5EvcD0vb_thUF6AaMDqNleWo-e4=",
     categoryName: Categories.sport),
  CategoryModel(imageUrl: "https://t3.ftcdn.net/jpg/00/52/14/94/360_F_52149432_4FhRgWtKJQFCM299StO3te3zwXF5KAfE.jpg",
   categoryName:  Categories.business),
  CategoryModel(imageUrl: "https://www.shutterstock.com/image-photo/computer-parts-close-up-chip-260nw-2539242453.jpg",
   categoryName:  Categories.technology),
  CategoryModel(imageUrl: "https://t3.ftcdn.net/jpg/01/66/70/32/360_F_166703275_YTHITBVnHD3tWS3q8RPvH0nFWmyrgAr5.jpg", 
  categoryName:  Categories.science),
  
];

  @override
  Widget build(BuildContext context) {
    return 
    SizedBox(
        height: 80 ,
        child: ListView.builder(
          itemCount:  categories.length,
          scrollDirection:  Axis.horizontal,
          itemBuilder: (context , index){
            return CategoryCard(cat: categories[index]);
          },
        ),

      );
  }
}