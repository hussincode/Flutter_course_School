import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  final Map<String, dynamic> user; // Follow camelCase convention

  const Profile({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    // Safely extract data with correct nesting paths
    final firstName = user["name"]?["first"] ?? "";
    final secondName = user["name"]?["last"] ?? "";
    final email = user["email"] ?? "";
    final street = user["location"]?["street"]?["name"] ?? "";
    final city = user["location"]?["city"] ?? ""; // Fixed path: city is inside location
    final imageUrl = user["picture"]?["thumbnail"] ?? "";

    final fullName = "$firstName $secondName";
    final fullAddress = "$street, $city";

    return Scaffold(
      appBar: AppBar(
        centerTitle: true, 
        title: Text(fullName),
      ),
      body: Card(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(imageUrl),
                radius: 35,
              ),
              const SizedBox(height: 8),
              Text(
                fullName,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              
              ListTile(
                leading: const Icon(Icons.email),
                title: const Text("Email"),
                subtitle: Text(email),
              ),
              
              const Divider(thickness: 1),
              
              ListTile(
                leading: const Icon(Icons.location_city),
                title: const Text("Address"),
                subtitle: Text(fullAddress),
              ),
            ],
          ),
        ),
      ),
    );
  }
}