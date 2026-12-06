import 'package:er/Provider/Cart_Provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Cartpage extends StatefulWidget {
  const new({super.key});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(centerTitle: true, title: Text("data")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Consumer<CartProvider>(
          builder: (context, value, child) {
            if (value.cartsModel == null) {
              value.Get();
              return CircularProgressIndicator();
            }
            return ListView.builder(
              itemCount: value.cartsModel!.Products.length,
              itemBuilder: (context, index) {
                final product = value.cartsModel!.Products[index];
                return ListTile(
                  leading: Image.network(product.image),
                  title: Text(product.productName),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () async {
                          int quantity = product.quantity;
                          if (quantity > 1) {
                            await value.update(
                              quantity: quantity + 1,
                              id: product.id,
                            );
                          }
                        },
                        icon: Icon(Icons.add),
                      ),
                      Text("${product.quantity}"),
                      IconButton(
                        onPressed: () async {
                          int quantity = product.quantity;
                          if (quantity > 1) {
                            await value.update(
                              quantity: quantity - 1,
                              id: product.id,
                            );
                          }
                        },
                        icon: Icon(Icons.minimize),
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
