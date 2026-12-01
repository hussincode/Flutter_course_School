import 'package:flutter/material.dart';
import 'package:moon/Pages/CartScreen.dart';
import 'package:moon/Providers/Cart_Provider.dart';
import 'package:moon/Providers/Product_Provider.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Shopping"),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Cartscreen()),
            ),
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<ProductProvider>(
          builder: (context, provider, child) {
            return GridView.builder(
              itemCount: provider.products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                final product = provider.products[index];

                return Card(
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          product.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      Text(product.name),
                      Text('${product.price}'),
                      Text(
                        product.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          await context.read<CartProvider>().add(
                            ProductId: product.id,
                            Quantity: 1,
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("data addeee")),
                          );
                        },
                        child: Text("Order now"),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
