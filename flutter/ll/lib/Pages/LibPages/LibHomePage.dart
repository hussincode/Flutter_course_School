import 'package:flutter/material.dart';
import 'package:ll/Providers/Lib.dart';
import 'package:provider/provider.dart';

class Libhomepage extends StatefulWidget {
  const Libhomepage({super.key});

  @override
  State<Libhomepage> createState() => _LibhomepageState();
}

class _LibhomepageState extends State<Libhomepage> {
  @override
  Widget build(BuildContext context) {
    final ProviderModel = context.read<Lib>();
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Lib")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Consumer<Lib>(
          builder: (context, Provider, child) {
            if (ProviderModel.libmodel == null) {
              return CircularProgressIndicator();
            }
            List boooks = Provider.libmodel!.Lib;
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: boooks.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.orange,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(14),
                  ),
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(16),
                    child:,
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
