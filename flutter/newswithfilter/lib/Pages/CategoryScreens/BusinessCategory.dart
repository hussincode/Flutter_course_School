import 'package:flutter/material.dart';
import 'package:newswithfilter/Providers/News_Provider.dart';
import 'package:provider/provider.dart';

class Businesscategory extends StatefulWidget {
  const Businesscategory({super.key});

  @override
  State<Businesscategory> createState() => _BusinesscategoryState();
}

class _BusinesscategoryState extends State<Businesscategory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Business News'),
      ),
      body: Padding(padding: const EdgeInsets.all(16.0),
      child: Consumer<NewsProvider>(
        builder: (context, newsProvider, child) {
          if (newsProvider.newsModel == null) {
            return const Text('No news available');
          } else {
            return ListView.builder(
              itemCount: newsProvider.newsModel!.Data.length,
              itemBuilder: (context, index) {
                final article = newsProvider.newsModel!.Data[index];
                return Card(
                  child: Column(
                    children: [
                      Image.network(article['urlToImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSICmPX7HVrXVG2gS_IWLY_caJf42RHkS3GgaBlU_cUAQ&s=10'),
                         Text(article['author'] ?? 'Unknown Author'),
                        Text(article['description'] ?? 'No Description'),
                      
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
    ));
  }
}