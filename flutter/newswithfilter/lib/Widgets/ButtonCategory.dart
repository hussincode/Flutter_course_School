import 'package:flutter/material.dart';
import 'package:newswithfilter/Providers/News_Provider.dart';
import 'package:provider/provider.dart';

class Buttoncategory extends StatelessWidget {
  final String category;
  final String categoryName;
  final Widget page;
  const Buttoncategory({
    super.key,
    required this.category,
    required this.categoryName,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsProvider>(
      builder: (context, newsProvider, child) {
        return Column(
          children: [
            GestureDetector(
              onTap: () {
                newsProvider.fetchCategoty(category);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => page),
                );
              },
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(image: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQR8Lf_XMIGZBtayJpJNPFmmCALIgEqjfv2qj3bedJAQw&s=10').image, fit: BoxFit.cover),
                ),
                child: Center(
                  child: Text(
                    categoryName,
                    style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0), fontSize: 16),
                  ),
                ),
              ),
            )
          ],
        );
      },
    );
  }
}
