import 'package:egybest/Pages/BookingPage.dart';
import 'package:egybest/Providers/MovicesProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Movicespage extends StatefulWidget {
  const Movicespage({super.key});

  @override
  State<Movicespage> createState() => _MovicespageState();
}

class _MovicespageState extends State<Movicespage> {
  @override
  void initState() {
    super.initState();
    // Fetch movies once when the page initializes instead of inside build()
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Movicesprovider>().GetMovices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Movices", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 234, 93, 51),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Consumer<Movicesprovider>(
          builder: (context, Provider, child) {
            final moviesList = Provider.moviesmodel?.movices;
            if (Provider.moviesmodel == null) { 
              Provider.GetMovices();
              return const Center(child: CircularProgressIndicator());
            } else {
              return ListView.builder(
                itemCount: moviesList!.length,
                itemBuilder: (context, index) {
                  final movie = moviesList[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      title: Text(movie['name'] ?? 'Untitled'),
                      leading: Image.network(
                        movie['poster'] ?? '',
                        width: 50,
                        height: 75,
                        fit: BoxFit.cover,

                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.movie, size: 40),
                      ),
                      subtitle: Text(movie['showDate']),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Bookingpage(Movi: movie,)),
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
