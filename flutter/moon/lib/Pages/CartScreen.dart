import 'package:flutter/material.dart';
import 'package:moon/Providers/Cart_Provider.dart';
import 'package:provider/provider.dart';

class Cartscreen extends StatefulWidget {
  const Cartscreen({super.key});

  @override
  State<Cartscreen> createState() => _CartscreenState();
}

class _CartscreenState extends State<Cartscreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<CartProvider>().getAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("My Cart")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<CartProvider>(
          builder: (context, provider, child) {
            if (provider.cartModel == null) {
              return Center(child: CircularProgressIndicator());
            }

            return ListView.separated(
              itemCount: provider.cartModel!.data!.length,
              separatorBuilder: (context, index) {
                return SizedBox(height: 12);
              },
              itemBuilder: (context, index) {
                final product = provider.cartModel!.data![index];

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Image.network(
                          product['image'],
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.image_not_supported,
                              size: 70,
                            );
                          },
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () async {
                                  int quantity = product['quantity'];

                                  if (quantity > 1) {
                                    await provider.updateQuantity(
                                      id: product['id'],
                                      Quantity: quantity - 1,
                                    );
                                  }
                                },
                                icon: const Icon(Icons.remove),
                              ),
                              Text(
                                "${product['quantity']}",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              IconButton(
                                onPressed: () async {
                                  int quantity = product['quantity'];

                                  await provider.updateQuantity(
                                    id: product['id'],
                                    Quantity: quantity + 1,
                                  );
                                },
                                icon: const Icon(Icons.add),
                              ),
                              SizedBox(width: 13),
                              IconButton(
                                onPressed: () async {
                                  await provider.Delete(id: product['id']);
                                },
                                icon: const Icon(Icons.delete),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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
