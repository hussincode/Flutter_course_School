import 'package:flutter/material.dart';
import 'package:egybest/Providers/MovicesProvider.dart';
import 'package:provider/provider.dart';

class Seatpage extends StatefulWidget {
  final Map<String, dynamic> movie;
  final Map<String, dynamic> seat;

  const Seatpage({super.key, required this.movie, required this.seat});

  @override
  State<Seatpage> createState() => _SeatpageState();
}

class _SeatpageState extends State<Seatpage> {
  final TextEditingController customerController = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Seat Details",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 234, 93, 51),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [
            Card(
              child: ListTile(
                title: Text(widget.movie['name'] ?? 'Untitled'),
                leading: Image.network(
                  widget.movie['poster'] ?? '',
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.movie),
                ),
                subtitle: Text(
                  "${widget.movie['showDate']} - ${widget.movie['showTime']}",
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: Colors.green,
              child: ListTile(
                title: Text(
                  widget.seat['seatNumber'] ?? '',
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  "Available",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: customerController,
              decoration: const InputDecoration(
                labelText: "Customer Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const Spacer(),

            Consumer<Movicesprovider>(
              builder: (context, provider, child) {
                return SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () async {
                            if (customerController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please enter your name"),
                                ),
                              );
                              return;
                            }

                            setState(() {
                              isLoading = true;
                            });

                            try {
                              await provider.AddBooking(
                                CustomerName: customerController.text.trim(),
                                seatId: widget.seat['seatId'],
                                movieId: widget.movie['id'],
                              );

                              if (!context.mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Booking successful!"),
                                  backgroundColor: Colors.green,
                                ),
                              );

                              Navigator.pop(context, true);
                            } catch (e) {
                              if (!context.mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Booking failed: $e"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } finally {
                              if (mounted) {
                                setState(() {
                                  isLoading = false;
                                });
                              }
                            }
                          },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                    ),

                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "Book Now",
                            style: TextStyle(color: Colors.white),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
