import 'package:egybest/Pages/BookingSeatPage.dart';
import 'package:egybest/Pages/Seatpage.dart';
import 'package:flutter/material.dart';

class Bookingpage extends StatefulWidget {
  final Map<String, dynamic> Movi;

  const Bookingpage({super.key, required this.Movi});

  @override
  State<Bookingpage> createState() => _BookingpageState();
}

class _BookingpageState extends State<Bookingpage> {
  @override
  Widget build(BuildContext context) {
    final List seats = widget.Movi['seats'] ?? [];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Booking seat",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 234, 93, 51),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [
            // Movie Details
            Card(
              child: ListTile(
                title: Text(widget.Movi['name'] ?? 'Untitled'),

                leading: Image.network(
                  widget.Movi['poster'] ?? '',
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.movie, size: 40),
                ),

                subtitle: Text(
                  "${widget.Movi['showDate']} - ${widget.Movi['showTime']}",
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Select Seat",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            // Screen
            Container(
              width: double.infinity,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  "SCREEN",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Seats Grid
            Expanded(
              child: GridView.builder(
                itemCount: seats.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1,
                ),

                itemBuilder: (context, index) {
                  final seat = seats[index];

                  final bool isBooked = seat['status'] == 'Booked';

                  return GestureDetector(
                    onTap: () {
                      if (isBooked) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Bookingseatpage(movie: widget.Movi, seat: seat),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Seatpage(movie: widget.Movi, seat: seat),
                          ),
                        );
                      }
                    },

                    child: Card(
                      color: isBooked ? Colors.red : Colors.green,

                      child: Center(
                        child: Text(
                          seat['seatNumber'] ?? '',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // Seat Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                statusItem(Colors.green, "Available"),
                statusItem(Colors.red, "Booked"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget statusItem(Color color, String title) {
    return Row(
      children: [
        CircleAvatar(radius: 7, backgroundColor: color),
        const SizedBox(width: 5),
        Text(title),
      ],
    );
  }
}
