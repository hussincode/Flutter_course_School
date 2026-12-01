import 'package:flutter/material.dart';
import 'package:newswithfilter/Pages/CategoryScreens/BusinessCategory.dart';
import 'package:newswithfilter/Pages/CategoryScreens/HealthCategory.dart';
import 'package:newswithfilter/Pages/CategoryScreens/ScienceCategory.dart';
import 'package:newswithfilter/Pages/CategoryScreens/SportCategory.dart';
import 'package:newswithfilter/Providers/News_Provider.dart';
import 'package:newswithfilter/Widgets/ButtonCategory.dart';
import 'package:provider/provider.dart';

class Chosecategory extends StatefulWidget {
  const Chosecategory({super.key});

  @override
  State<Chosecategory> createState() => _ChosecategoryState();
}

class _ChosecategoryState extends State<Chosecategory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Choose Category')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Buttoncategory(
                    category: "business",
                    categoryName: "Business",
                    page: Businesscategory(),
                  ),
                  SizedBox(width: 16.0),
                  Buttoncategory(
                    category: "health",
                    categoryName: "Health",
                    page: Healthcategory(),
                  ),
                ],
              ),
              SizedBox(height: 16.0),
              Row(
                children: [
                  Buttoncategory(
                    category: "sports",
                    categoryName: "Sports",
                    page: Sportcategory(),
                  ),
                  SizedBox(width: 16.0),
                  Buttoncategory(
                    category: "science",
                    categoryName: "Science",
                    page: Sciencecategory(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
