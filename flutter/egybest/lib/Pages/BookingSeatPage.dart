import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Bookingseatpage extends StatefulWidget {
  final Map<String, dynamic> movie;
  final seat;
  const Bookingseatpage({super.key, required this.movie, required this.seat});

  @override
  State<Bookingseatpage> createState() => _BookingseatpageState();
}

class _BookingseatpageState extends State<Bookingseatpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar());
  }
}
