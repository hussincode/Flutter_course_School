import 'package:flutter/material.dart';

class GridPage extends StatelessWidget {
  const GridPage({super.key});

  final List items = const [
    {"title": "Item 1", "price": "\$10", "icon": Icons.star},
    {"title": "Item 2", "price": "\$20", "icon": Icons.favorite},
    {"title": "Item 3", "price": "\$30", "icon": Icons.shopping_cart},
    {"title": "Item 4", "price": "\$40", "icon": Icons.person},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple Grid")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,           
            crossAxisSpacing: 10,        
            mainAxisSpacing: 10,         
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item["icon"], size: 40, color: Colors.blue),
                  const SizedBox(height: 10),
                  Text(
                    item["title"],
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item["price"],
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}