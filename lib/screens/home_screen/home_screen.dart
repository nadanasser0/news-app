import 'package:flutter/material.dart';
import 'package:flutter_application_4/screens/home_screen/widgets/category_card.dart';
import 'package:flutter_application_4/screens/home_screen/widgets/category_listview.dart';
import 'package:flutter_application_4/screens/home_screen/widgets/news_listview.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        //بتجيب التايتل فى النص لو مش متحكم فيه Row
        // centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("News", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(
              "Cloud",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
            ),
          ],
        ),


      ),
      body:
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
         CategoryListview(),
         SizedBox(height: 20,),
         NewsListview(),
          ]),
      ),
    );
  }
}
