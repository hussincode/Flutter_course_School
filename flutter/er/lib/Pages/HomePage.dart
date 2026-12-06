import 'package:er/Pages/CartPage.dart';
import 'package:er/Provider/Auth_Provider.dart';
import 'package:er/Provider/Cart_Provider.dart';
import 'package:er/Provider/Product_proveder.dart';
import 'package:material_ui/material_ui.dart';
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
              MaterialPageRoute(builder: (context) => Cartpage()),
            ),
            icon: Icon(Icons.abc),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Consumer<ProductProveder>(
          builder: (context, Provider, child) {
            if (Provider.producModel == null) {
              Provider.Get();
              return CircularProgressIndicator();
            }
            return GridView.builder(
              itemCount: Provider.producModel!.products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                final product = Provider.producModel!.products[index];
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
                      Text(product.price.toString()),
                      Text(
                        product.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          await context.read<CartProvider>().add(
                            productId: product.id,
                            quantity: 1,
                          );
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text("addeddd")));
                        },

                        child: Text("data"),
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
