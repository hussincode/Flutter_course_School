import 'dart:io';

import 'package:ecom/Pages/Cart_Page.dart';
import 'package:ecom/Provider/Product_Provider.dart';
import 'package:ecom/Services/Auth_Services.dart';
import 'package:ecom/Services/Cart_Services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const new({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("data"),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Cartscreen()),
            ),
            icon: Icon(Icons.abc),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Consumer<ProductProvider>(
          builder: (context, Provider, child) {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: Provider.products.length,
              itemBuilder: (context, index) {
                final product = Provider.products[index];
                final Qua = 1;
                return Card(
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          product['image'],
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(product['name']),
                      Text(product['price'].toString()),
                      Text(product['description']),
                      ElevatedButton(
                        onPressed: () async {
                          await CartServices.Add(
                            productId: product['id'],
                            quantity: Qua,
                          );
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text("Adeeeee")));
                        },
                        child: Text("Order Now"),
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
